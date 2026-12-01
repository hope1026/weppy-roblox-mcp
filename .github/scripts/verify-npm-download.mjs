import { exec } from 'node:child_process';
import { appendFile, mkdtemp, readFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { promisify } from 'node:util';
import { createHash } from 'node:crypto';
import { setTimeout as delay } from 'node:timers/promises';
import { pathToFileURL } from 'node:url';

const name = '@weppy/roblox-mcp';
const registry = 'https://registry.npmjs.org';
const versionPattern = /^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)(?:-[0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*)?(?:\+[0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*)?$/;
const integrityPattern = /^sha512-[A-Za-z0-9+/]{86}==$/;

export async function verifyNpmDownload(requested, expectedIntegrity, { fetcher = fetch, wait = delay, deadline = AbortSignal.timeout(600_000) } = {}) {
  if (!versionPattern.test(requested) || !integrityPattern.test(expectedIntegrity)) {
    throw new Error('Exact release version and SHA-512 integrity are required');
  }
  let manifest;
  async function get(url) {
    const response = await fetcher(url, {
      redirect: 'error', credentials: 'omit', signal: AbortSignal.any([deadline, AbortSignal.timeout(15_000)]),
    });
    if (response.status === 404) {
      await response.body?.cancel();
      return null;
    }
    if (response.status !== 200) throw new Error(`Registry returned HTTP ${response.status}`);
    return response;
  }
  for (let attempt = 1; attempt <= 60; attempt++) {
    if (!manifest) {
      const response = await get(`${registry}/@weppy%2Froblox-mcp/${encodeURIComponent(requested)}`);
      if (response) {
        manifest = await response.json();
        if (manifest?.name !== name || !versionPattern.test(manifest.version) ||
            manifest.version !== requested) throw new Error('Registry package identity mismatch');
        const tarball = `${registry}/${name}/-/roblox-mcp-${manifest.version}.tgz`;
        if (manifest.dist?.tarball !== tarball || !integrityPattern.test(manifest.dist.integrity) ||
            manifest.dist.integrity !== expectedIntegrity) {
          throw new Error('Registry tarball URL or integrity mismatch');
        }
      }
    }
    if (manifest) {
      const response = await get(manifest.dist.tarball);
      if (response) {
        const hash = createHash('sha512');
        for await (const chunk of response.body) hash.update(chunk);
        if ('sha512-' + hash.digest('base64') !== manifest.dist.integrity) throw new Error('Downloaded tarball integrity mismatch');
        return manifest.version;
      }
    }
    if (attempt < 60) await wait(10_000, undefined, { signal: deadline });
  }
  throw new Error('Registry download still returned HTTP 404');
}

// 설치 검사는 검증된 latest와 tarball을 이 캐시에서 우선 읽고, 없는 의존성은 npm에서 받는다.
export async function prepareNpmInstall({ run = promisify(exec), wait = delay, verify = verifyNpmDownload } = {}) {
  const deadline = AbortSignal.timeout(600_000);
  const directory = await mkdtemp(join(process.env.RUNNER_TEMP || tmpdir(), 'weppy-install-npm-'));
  const cache = join(directory, 'cache');
  const cleanEnv = Object.fromEntries(Object.entries(process.env).filter(([key]) =>
    !/^npm_config_|^(?:npm_token|node_auth_token)$/i.test(key)));
  const options = {
    cwd: directory, signal: deadline, maxBuffer: 4 * 1024 * 1024,
    env: {
      ...cleanEnv, npm_config_registry: registry, npm_config_cache: cache,
      npm_config_userconfig: join(directory, 'user.npmrc'), npm_config_globalconfig: join(directory, 'global.npmrc'),
      npm_config_fetch_retries: '0', npm_config_fetch_timeout: '15000',
    },
  };
  for (let attempt = 1; ; attempt++) {
    try {
      await run('npm cache add @weppy/roblox-mcp@latest', options);
      break;
    } catch (error) {
      if (attempt >= 60 || !/npm (?:error|ERR!) code E404/i.test(error.stderr ?? '')) throw error;
      await wait(10_000, undefined, { signal: deadline });
    }
  }
  const result = await run('npm pack --offline --ignore-scripts --json @weppy/roblox-mcp@latest', options);
  const [pack] = JSON.parse(result.stdout);
  if (pack?.name !== name || !versionPattern.test(pack.version) || pack.filename !== `weppy-roblox-mcp-${pack.version}.tgz`) {
    throw new Error('Cached npm package identity mismatch');
  }
  const bytes = await readFile(join(directory, pack.filename));
  const integrity = 'sha512-' + createHash('sha512').update(bytes).digest('base64');
  if (integrity !== pack.integrity) throw new Error('Cached npm tarball integrity mismatch');
  await verify(pack.version, integrity, { deadline });
  return { cache, version: pack.version, tarball: join(directory, pack.filename) };
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  if (process.argv[2] === 'prepare-install') {
    const { cache, tarball, version } = await prepareNpmInstall();
    await appendFile(process.env.GITHUB_OUTPUT, `cache=${cache}\ntarball=${tarball}\n`);
    console.log(`Verified installation cache for ${name}@${version}`);
  } else {
    const version = await verifyNpmDownload(process.argv[2], process.env.EXPECTED_INTEGRITY);
    console.log(`Verified registry download for ${name}@${version}`);
  }
}
