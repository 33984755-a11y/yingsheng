#!/usr/bin/env python3
from pathlib import Path

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
ASSET_DIR = ROOT / "Assets"
SOURCE_PATH = ASSET_DIR / "Yingsheng-logo-source.png"
ICONSET_DIR = ASSET_DIR / "AppIcon.iconset"
PREVIEW_PATH = ASSET_DIR / "Yingsheng-AppIcon-1024.png"

SIZES = {
    "icon_16x16.png": 16,
    "icon_16x16@2x.png": 32,
    "icon_32x32.png": 32,
    "icon_32x32@2x.png": 64,
    "icon_128x128.png": 128,
    "icon_128x128@2x.png": 256,
    "icon_256x256.png": 256,
    "icon_256x256@2x.png": 512,
    "icon_512x512.png": 512,
    "icon_512x512@2x.png": 1024,
}


def main() -> None:
    if not SOURCE_PATH.exists():
        raise SystemExit(f"Missing required icon source: {SOURCE_PATH}")

    source = Image.open(SOURCE_PATH).convert("RGBA")
    width, height = source.size
    if width != height:
        side = min(width, height)
        left = (width - side) // 2
        top = (height - side) // 2
        source = source.crop((left, top, left + side, top + side))

    ICONSET_DIR.mkdir(parents=True, exist_ok=True)
    for filename, size in SIZES.items():
        source.resize((size, size), Image.Resampling.LANCZOS).save(ICONSET_DIR / filename)

    source.resize((1024, 1024), Image.Resampling.LANCZOS).save(PREVIEW_PATH)
    print(f"Wrote {ICONSET_DIR} from {SOURCE_PATH}")
    print(f"Wrote {PREVIEW_PATH}")


if __name__ == "__main__":
    main()
