import { copyFileSync, mkdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const source = fileURLToPath(new URL('./plugins/weppy-roblox-mcp/', import.meta.url));
const { name, version } = JSON.parse(readFileSync(join(source, '.claude-plugin/plugin.json'), 'utf8'));
const files = readFileSync(join(source, 'required-skill-files.txt'), 'utf8').trim().split(/\r?\n/);
if (files.some(file => !/^skills\/[\w./-]+$/.test(file) || file.split('/').includes('..'))) {
  throw new Error('Invalid skill path');
}

// 기존 플러그인은 건드리지 않고 새 디렉터리에 가이드와 참조 파일만 준비한다.
const target = resolve(process.argv[2] || name);
mkdirSync(target);
try {
  for (const dir of ['.cursor-plugin', '.grok-plugin']) {
    const manifest = { name, version, description: 'WEPPY AI Agent Plugin' };
    mkdirSync(join(target, dir));
    writeFileSync(join(target, dir, 'plugin.json'), JSON.stringify(manifest, null, 2) + '\n');
  }
  for (const file of ['LICENSE', ...files]) {
    mkdirSync(dirname(join(target, file)), { recursive: true });
    copyFileSync(join(source, file), join(target, file));
  }
  console.log('Prepared WEPPY AI Agent Plugin ' + version + ' in ' + target);
} catch (error) {
  rmSync(target, { recursive: true, force: true });
  throw error;
}
