# TERATRON changelog

## [2.2.0] - 2026-12-24

### New
- **A new icon.** A split window whose dividers draw a T, with its own drawing for each small size, so it stays sharp in the taskbar.

### Fixed
- TERATRON 98's splash screen, About box and Start menu banner still said SWARMUX.
- Terminals use less memory for each drawn row, most of all with many colored backgrounds.

## [2.1.0] - 2026-12-22
<!-- spotlight -->

### New
- **SWARMUX is now TERATRON.** The app, the `teratron` command, `teratron-core` and every download carry the new name. `hc` stays `hc`.
- TERATRON installs beside an old SWARMUX and starts with its own settings in `~/.config/teratron`. To bring yours over, copy the files from `~/.config/swarmux`; in your own mods, change `swarmux` to `teratron`.
- The Windows app has the caption buttons Windows draws: full height, flush with the corner, and close turns red.
- The + button follows the last tab, and with many tabs the strip scrolls. A narrow window shows Files and Changes as icons.
- In TERATRON 98, taskbar buttons read as the title of their window.

### Fixed
- Links open only safe schemes. A click on a link to a program opens its folder instead of running it, and network share paths are no longer checked when you point at them.
- A toast about an agent closes once that agent is on screen.
- The Changes panel says "1 file" for one file, and shows no count when nothing changed.
- Security updates for 23 dependency advisories. One remains: `rsa` (RUSTSEC-2023-0071), used by the mod runtime.

### Changed
- The Linux binary is 64 MB, down from 99 MB.

## [2.0.1] - 2026-11-28

### New
- **TERATRON green.** The focused pane, highlights and controls use the TERATRON accent in the default dark and light themes.
- A cleaner welcome and agents list: no beta badge, shorter hints.

## [2.0.0] - 2026-11-28
<!-- spotlight -->

### New
- **TERATRON 2 is a native app.** A GPU-drawn window for terminals and coding agents: spaces, tabs, splits, an agents list that shows who is working, blocked or done, and layouts and mods you can change while it runs.
- **Your terminals outlive the window.** They run in teratron-core, so closing or updating TERATRON keeps them going, and after a reboot each pane comes back in its last folder.
- **Other machines, side by side.** Add an SSH machine or WSL and its spaces run their terminals there.
- **No telemetry.** TERATRON sends no usage data; it only checks GitHub for updates. Feedback opens a GitHub issue for you to review.
