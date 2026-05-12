# Vectors in the Real World — Ray Tracing with POV-Ray

Scene files and support scripts for the _Vectors in the Real World_ lesson sequence.

## Repository layout

```
scenes/
  lesson01.pov      Lesson 1 starting scene — three spheres
  lesson02.pov      Lesson 2 starting scene — animation with clock
  lesson02.ini      Animation render settings for lesson02.pov
  lesson03.pov      Lesson 3 starting scene — materials and textures

renders/            Rendered images appear here (created automatically)

make_gif.py         Assembles lesson02 frames into an animated GIF
```

## Quick start

1. Follow the **Setup Guide** to install POV-Ray and configure the VS Code extension (macOS), or install POV-Ray for Windows.
2. Open this folder in VS Code (macOS) or POV-Ray for Windows.
3. Open `scenes/lesson01.pov`.
4. Click the **Render** button in the top-right corner of the editor (macOS), or press **F9** (Windows).
5. The rendered image opens automatically.

## Rendering an animation (Lesson 2)

```bash
# From the terminal, inside this folder:
povray lesson02.ini

# Then assemble the frames into a GIF:
python3 make_gif.py
```

The GIF is saved to `renders/lesson02.gif`.
Use `python3 make_gif.py --help` for options (scene name, frame rate, output file).

## Requirements

| Tool                | Version    | Where to get it                                                   |
| ------------------- | ---------- | ----------------------------------------------------------------- |
| POV-Ray             | 3.7        | https://www.povray.org (Windows) · `brew install povray` (macOS)  |
| VS Code             | any recent | https://code.visualstudio.com (macOS only)                        |
| POV-Ray 2 extension | any        | VS Code Extensions panel, search _POV-Ray 2_ (macOS only)         |
| Python + Pillow     | 3.9+       | pre-installed on school machines · `pip install Pillow` if needed |
