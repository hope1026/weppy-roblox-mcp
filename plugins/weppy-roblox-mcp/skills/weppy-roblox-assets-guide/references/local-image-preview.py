"""Build a Studio-only LocalScript for a single ImageLabel or ImageButton."""

import argparse
import base64
from pathlib import Path
import shutil
import subprocess

from PIL import Image


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("png", type=Path, help="Cropped production image")
    parser.add_argument("output", type=Path, help="Destination .client.luau file")
    parser.add_argument("--max-edge", type=int, default=96, help="Longest preview edge in pixels")
    args = parser.parse_args()
    if not 1 <= args.max_edge <= 512:
        parser.error("--max-edge must be in the range 1..512")
    if args.output.resolve() == args.png.resolve():
        parser.error("Choose a separate output path for the script")

    with Image.open(args.png) as source:
        image = source.convert("RGBA")
    image.thumbnail((args.max_edge, args.max_edge), Image.Resampling.LANCZOS)
    pixels = image.tobytes()
    decoder = ""
    zstd = shutil.which("zstd")
    if zstd:
        pixels = subprocess.run(
            [zstd, "-q", "-c", f"--stream-size={len(pixels)}"],
            input=pixels, capture_output=True, check=True,
        ).stdout
        decoder = "pixels = encoding:DecompressBuffer(pixels, Enum.CompressionAlgorithm.Zstd)\n"
    encoded = base64.b64encode(pixels).decode("ascii")
    args.output.write_text(f"""-- Studio 시각 미리보기용이며 라이브 게임에서는 실행하지 않습니다.
if not game:GetService("RunService"):IsStudio() then return end
local target = script.Parent
assert(target:IsA("ImageLabel") or target:IsA("ImageButton"), "Expected image control")
local encoding = game:GetService("EncodingService")
local size = Vector2.new({image.width}, {image.height})
local pixels = encoding:Base64Decode(buffer.fromstring("{encoded}"))
{decoder}assert(buffer.len(pixels) == size.X * size.Y * 4, "Invalid RGBA length")
local art = assert(game:GetService("AssetService"):CreateEditableImage({{ Size = size }}))
art:WritePixelsBuffer(Vector2.zero, size, pixels)
target.ImageContent = Content.fromObject(art)
target.Destroying:Once(function() art:Destroy() end)
""", encoding="utf-8")


if __name__ == "__main__":
    main()
