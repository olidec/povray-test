# Vectors in the Real World — Ray Tracing with POV-Ray

Course materials for a secondary-level lesson sequence connecting
vector geometry to ray tracing using POV-Ray and Visual Studio Code.

## Getting started

### 1. Clone this repository

```
git clone https://github.com/YOUR-USERNAME/povray-vectors.git
cd povray-vectors
```

Then open the folder in VS Code:

```
code .
```

**Important:** always open the *folder*, not an individual file.
The VS Code settings that control where rendered images are saved
only work when a folder is open.

### 2. Follow the setup guide

See [`lessons/setup.pdf`](lessons/setup.pdf) for step-by-step
installation instructions for macOS and Windows, including how to
configure the POV-Ray extension for VS Code.

### 3. Update `.vscode/settings.json`

After installing POV-Ray, edit `.vscode/settings.json` and set
`povray.enginePath` and `povray.libraryPath` for your operating
system. The file contains commented instructions for each platform.

### 4. Start with Lesson 1

Open `scenes/lesson01.pov` and follow along with
`lessons/lesson01.pdf`.

Render any `.pov` file by pressing **Ctrl+Shift+B** (Windows/Linux)
or **Cmd+Shift+B** (macOS). The rendered image appears in the
`renders/` folder and opens automatically.

## Repository structure

```
povray-vectors/
├── .vscode/
│   └── settings.json       VS Code extension settings
├── lessons/
│   ├── setup.typ           Setup guide (source)
│   ├── lesson01.typ        Lesson 1 document (source)
│   └── ...
├── scenes/
│   ├── lesson01.pov        Scene file for Lesson 1
│   └── ...
├── renders/                Your rendered images appear here
└── README.md
```

## Requirements

- [POV-Ray 3.7](https://www.povray.org) (free)
- [Visual Studio Code](https://code.visualstudio.com) (free)
- VS Code extension: **POV-Ray 2** by Virtual Whirlwind
  (`ext install virtual-whirlwind.vscode-povray2`)
