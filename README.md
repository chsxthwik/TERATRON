<p align="center"><img src="app/assets/icons/teratron.svg" width="112" alt="TERATRON logo"></p>

<h1 align="center">TERATRON</h1>

<p align="center">A native, GPU-drawn home for your terminals and coding agents.<br>See at a glance which agent needs you. Close the window and everything keeps running.</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset=".github/assets/window-light.png">
    <img src=".github/assets/window-dark.png" alt="The TERATRON window. Left: four spaces and the agents list, grouped into Needs you, Done, Working and Idle. Middle: a coding agent above a shell. Right: the Changes panel with a diff and a commit box.">
  </picture>
</p>

## Install

**Windows** (PowerShell, x64, Windows 10 1803 or newer):

```powershell
irm https://chsxthwik.github.io/TERATRON/app/install.ps1 | iex
```

**Linux** (x86_64 or ARM64, with a desktop session and Vulkan):

```sh
curl -fsSL https://chsxthwik.github.io/TERATRON/app/install.sh | sh
```

The installer puts the app in your user folder (no admin needed), adds it to the Start menu or your apps, and installs the core (`hc`) if it is missing. Updates download in the background and apply when you restart the app; your terminals keep running.

## What you get

Give each project or machine its own space, then split any tab into terminals and panels. Coding agents you start in a terminal are listed on the left as working, blocked, done or idle, and a sound and a notification tell you when one needs you.

Terminals run in `teratron-core`, a separate process. Closing or updating the app never ends them, and after a reboot every pane comes back in its last folder.

Two optional panels sit beside your terminals. Files shows the current folder as a tree with highlighted previews. Changes shows every edited file with its diff and a commit box.

Add an SSH host or a WSL distro and its spaces run there.

Themes, fonts, keys, layouts and JavaScript mods are plain files that reload as you save them.

There is no telemetry and no account. The app goes online only to check GitHub for updates.

## TERATRON 98

One of the built-in layouts takes the same workspace back to 1998. Every terminal is a window with a title bar, your spaces are folders on the desktop, the taskbar tray shows what each agent is doing, and an assistant in the corner tells you when one is waiting. There is a Start menu, a Run box, Mines and Solitaire.

<p align="center"><img src=".github/assets/teratron-98-desktop.png" width="800" alt="TERATRON 98: a desktop where each terminal is a window and each space is a folder. An assistant in the corner says an agent in another space is waiting and offers to take you there."></p>

Press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> to step through the layouts, or pick *Layout: TERATRON 98* in the command palette (<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>P</kbd>). Log Off takes you back.

## Build from source

[`app/`](app/README.md) is the desktop app, written in Rust with GPUI. [`core/`](core/README.md) is the runtime that keeps the terminals alive.

You need Rust 1.95 and Zig 0.16:

```sh
git clone --recurse-submodules https://github.com/chsxthwik/TERATRON.git
cd TERATRON/core && cargo build --release
cd ../app && cargo build --release
```

Releases are built by [GitHub Actions](.github/workflows/release.yml) from tagged source.

## Credits and license

Licensed under the [Apache License 2.0](LICENSE). See [NOTICE](NOTICE).

Made by **QUANTUM**.
