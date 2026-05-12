#!/usr/bin/env python3
"""
make_gif.py
Assemble numbered PNG frames from the renders/ folder into an animated GIF.

Usage:
    python3 make_gif.py                      # uses defaults below
    python3 make_gif.py --scene lesson02     # explicit scene name
    python3 make_gif.py --fps 15             # change frame rate
    python3 make_gif.py --scene lesson02 --fps 24 --out my_animation.gif

Requirements:
    pip install Pillow
"""

import argparse
import glob
import os
import sys
from pathlib import Path


def find_frames(renders_dir: Path, scene: str) -> list[Path]:
    """Return sorted list of PNG frames matching the scene prefix."""
    pattern = str(renders_dir / f"{scene}*.png")
    frames = sorted(Path(p) for p in glob.glob(pattern))
    return frames


def make_gif(frames: list[Path], output: Path, fps: int) -> None:
    try:
        from PIL import Image
    except ImportError:
        print("Pillow is not installed. Run:  pip install Pillow")
        sys.exit(1)

    if not frames:
        print("No frames found. Check that POV-Ray has finished rendering.")
        sys.exit(1)

    print(f"Found {len(frames)} frame(s). Assembling GIF...")

    images = [Image.open(f).convert("RGBA") for f in frames]
    duration_ms = round(1000 / fps)

    images[0].save(
        output,
        save_all=True,
        append_images=images[1:],
        optimize=False,
        duration=duration_ms,
        loop=0,          # 0 = loop forever
    )

    size_kb = output.stat().st_size // 1024
    print(f"Saved {output}  ({len(images)} frames, {fps} fps, {size_kb} KB)")


def main() -> None:
    parser = argparse.ArgumentParser(description="Assemble POV-Ray frames into a GIF.")
    parser.add_argument("--scene",  default="lesson02",
                        help="Scene name prefix (default: lesson02)")
    parser.add_argument("--fps",    type=int, default=12,
                        help="Frames per second (default: 12)")
    parser.add_argument("--out",    default=None,
                        help="Output filename (default: renders/<scene>.gif)")
    parser.add_argument("--renders", default="renders",
                        help="Folder containing PNG frames (default: renders/)")
    args = parser.parse_args()

    renders_dir = Path(args.renders)
    if not renders_dir.is_dir():
        print(f"Renders folder not found: {renders_dir}")
        print("Make sure POV-Ray has finished rendering before running this script.")
        sys.exit(1)

    output = Path(args.out) if args.out else renders_dir / f"{args.scene}.gif"
    frames = find_frames(renders_dir, args.scene)

    if not frames:
        print(f"No PNG files matching '{args.scene}*.png' found in {renders_dir}/")
        print("Run POV-Ray with lesson02.ini first to generate the frames.")
        sys.exit(1)

    make_gif(frames, output, args.fps)


if __name__ == "__main__":
    main()
