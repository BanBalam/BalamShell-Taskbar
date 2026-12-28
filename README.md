<div align="center">

<h1>Balam Shell</h1>

<p><strong>Liquid Glass native desktop shell for Windows 11, written in pure Rust.</strong></p>

<p>
  <a href="https://github.com/BanBalam/BalamShell-Taskbar/releases/latest"><img src="https://img.shields.io/github/v/release/BanBalam/BalamShell-Taskbar?style=flat-square&color=0ea5e9&label=Release" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/Windows%2011-x64-0284c7?style=flat-square" alt="Windows 11 x64">
  <img src="https://img.shields.io/badge/Rust-1.90%2B-10b981?style=flat-square" alt="Rust 1.90+">
  <img src="https://img.shields.io/badge/Binary-4.4%20MB-f59e0b?style=flat-square" alt="4.4 MB binary">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-64748b?style=flat-square" alt="GPL-3.0 License"></a>
</p>

<p>
  <a href="#quick-install--update"><strong>Download Setup</strong></a> ·
  <a href="#gallery"><strong>Gallery</strong></a> ·
  <a href="#features"><strong>Features</strong></a> ·
  <a href="#configuration"><strong>Configuration</strong></a> ·
  <a href="https://github.com/BanBalam/BalamShell-Taskbar/releases/download/v0.6.3/balam-shell-promo.mp4"><strong>Watch 1080p 60fps Video</strong></a>
</p>

<br>

<a href="https://github.com/BanBalam/BalamShell-Taskbar/releases/download/v0.6.3/balam-shell-promo.mp4">
  <img src="docs/images/demo.webp" width="100%" alt="Balam Shell animated preview: Hybrid Liquid Glass desktop, top Dynamic Island notch, magnifying dock, multi-monitor window drag, and adaptive wallpapers">
</a>

<p><sub>Click the preview above to watch the full <strong>1080p 60fps launch video with audio</strong> (<a href="https://github.com/BanBalam/BalamShell-Taskbar/releases/download/v0.6.3/balam-shell-promo.mp4">balam-shell-promo.mp4</a>).</sub></p>

</div>

---

**Balam Shell** replaces the Windows 11 taskbar, Start menu, Alt+Tab switcher, and Quick Settings with a single native **4.4 MB** executable built on `Win32`, `Direct2D WARP`, and `Windows.UI.Composition`.

No Electron. No WebView2. No background service. No per-frame CPU loops: the process sleeps in `GetMessageW` at **0% idle CPU** and **~30 MB RAM** on dual-monitor setups.

> Built on and inspired by the 6-crate Rust compositor architecture of [**fursonek/smooth**](https://github.com/fursonek/smooth), reimagined around a Hybrid **Top Notch + Magnifying Dock + Classic Tray** layout, crystal **Liquid Glass** finishes, strict per-monitor isolation, and in-place self-updating.

---

## Gallery

<p align="center">
  <img src="docs/images/hero-hybrid.jpg" width="100%" alt="Balam Shell Hybrid Liquid Glass Desktop">
  <br>
  <sub><strong>Hybrid Liquid Glass Desktop:</strong> top-attached Dynamic Island notch, magnifying bottom dock, classic Windows tray (keyboard layout, network, volume, 2-line clock), and RAM monitor.</sub>
</p>

<table>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/notch-home.jpg" width="100%" alt="Top Dynamic Island Notch Home Drawer"><br>
      <sub><strong>Top Notch & Home Drawer</strong><br>Click the top notch to expand Music, Timer/Stopwatch, Stash, To-do, Notifications, and Calendar.</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/multimonitor-drag.jpg" width="100%" alt="Multi-Monitor Live Window Preview Drag"><br>
      <sub><strong>Multi-Monitor Drag & Isolation</strong><br>Drag live window previews across monitors; fullscreen games hide strictly on their own display.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/alttab-live.jpg" width="100%" alt="Native Compositor Live Alt+Tab Switcher"><br>
      <sub><strong>Live Compositor Alt+Tab</strong><br>Instant DWM thumbnails, type-to-filter, number jump, and zero animation lag.</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/themes-amber.jpg" width="100%" alt="Adaptive Liquid Glass Dark Theme (Solar Amber)"><br>
      <sub><strong>Adaptive Liquid Glass (Dark)</strong><br>Notch Home, Start/Search, and Quick Settings automatically follow your wallpaper palette.</sub>
    </td>
  </tr>
</table>

<p align="center">
  <img src="docs/images/themes-light.jpg" width="100%" alt="Adaptive Liquid Glass Daylight Theme">
  <br>
  <sub><strong>Daylight Liquid Glass:</strong> automatic WCAG-safe contrast across bright wallpapers and light mode.</sub>
</p>

---

## Quick Install & Update

No Rust toolchain or administrator rights required. Works on **Windows 11 x64**.

### Windows Installer Setup (Recommended)

1. Download **`BalamShell-Setup.exe`** from [**Latest Release**](https://github.com/BanBalam/BalamShell-Taskbar/releases/latest).
2. Double-click **`BalamShell-Setup.exe`** and pick your preferred options in the setup wizard (English or Spanish):
   - Theme (`Auto`, `Dark`, `Light`), Glass Finish (`Liquid Glass`, `Dichroic Prism`, `Obsidian`, `Neo-Brutalist`, `Classic`), and Layout (`Hybrid` or `Classic`).
   - Start with Windows, replace the native taskbar (or leave it side-by-side to preview), and auto-hide when apps are maximized.
3. Click **Install** -> **Finish**. Balam Shell installs cleanly into `%LOCALAPPDATA%\Programs\BalamShell\`, preserves existing settings when upgrading, and restores the Windows taskbar automatically if you ever uninstall from *Installed Apps*.

### One-Line PowerShell Install or Clean Update

```powershell
irm https://raw.githubusercontent.com/BanBalam/BalamShell-Taskbar/main/install.ps1 | iex
```

Downloads the latest `balam-shell.exe`, verifies its **SHA-256** digest, replaces any older copy without touching `config.toml`, cleans up temporary files, and restarts Balam Shell automatically.

### Portable Manual Download

Grab `balam-shell.exe` (and `SHA256SUMS.txt`) from [**Releases**](https://github.com/BanBalam/BalamShell-Taskbar/releases/latest):

```powershell
# 1. Try safely alongside your normal Windows taskbar first (changes nothing)
.\balam-shell.exe --try

# 2. Install cleanly into %LOCALAPPDATA%\Programs\BalamShell\
.\balam-shell.exe --install
```

### Updating Without Uninstalling

- **Inside the app (1 click):** open **Settings > About > Look for a new one** -> **Update now** (verifies SHA-256, swaps atomically with 20-second crash rollback, deletes leftovers).
- **From PowerShell:** run `balam-shell.exe --update` (add `--force` to reinstall the same version) or re-run the `install.ps1` one-liner above.

### CLI Flags & Recovery

| Command | Action |
|---|---|
| `balam-shell.exe --try` | Preview safely next to the native Windows taskbar |
| `balam-shell.exe --install` | Install or cleanly overwrite `%LOCALAPPDATA%\Programs\BalamShell\balam-shell.exe` |
| `balam-shell.exe --update` | Self-update in place from GitHub Releases (`--force` to reinstall) |
| `balam-shell.exe --restore` | Immediately restore the native Windows taskbar |
| `balam-shell.exe --uninstall` | Stop cleanly, restore taskbar, remove shortcut and startup entry |
| `balam-shell.exe --version` | Print installed version |

> **Crash safety:** a tiny guard process (`~2.4 MB` RAM, `0%` CPU) monitors `balam-shell.exe` and automatically restores the Windows taskbar if the shell ever exits unexpectedly.

---

## Features

- **Top Dynamic Island Notch (`Island::Pill`):**
  - Attaches flush to `y = 0`, hides cleanly behind open apps, and expands on click into a tabbed drawer (**Music**, **Timer & Stopwatch**, **Clipboard Stash**, **To-do**, **Notifications** with *Clear everything*, and **Calendar**) with a bottom `^` collapse chevron.
  - Independent `70%` to `130%` size slider, custom horizontal placement, and optional **Combine with taskbar** mode.
- **Five Native Glass Finishes (`look.finish`):**
  - `liquid`: ultra-clear monochrome glass (`tint` down to `0.05`) with crisp curved highlights.
  - `prism`: 5-stop diagonal dichroic spectral rim with top specular catch-light.
  - `obsidian`: deep matte charcoal-black pills with a crisp glass rim.
  - `brutalist`: 2px solid ink border and hard offset shadow.
  - `classic`: Smooth's original frosted glass.
- **Hybrid Zoom Dock & Movable Islands:**
  - Smooth compositor-driven parabolic icon zoom (`magnify = true`), live DWM window previews draggable across monitors, and automatic pin sync with Windows.
  - Drag any island to reposition it; **right-click any island** to **Lock / Unlock position** or **Reset position** back to default.
- **Classic Windows Tray & Direct Quick Settings:**
  - Captures background system tray icons behind a `^` popup or directly `inline`, shows live keyboard layout (`GetKeyboardLayout`), clock right-click menu (Date & Time / Notifications), and instant in-place controls for **Bluetooth A2DP/HFP**, **Ethernet + Wi-Fi**, **Sound mixer**, **Night Light**, **Project**, and **Accessibility**.
- **True Multi-Monitor & Game Isolation:**
  - Fullscreen games and videos hide the bar strictly on that display (`step_aside`), while desktop monitors stay active (including across `Win+D` Show Desktop, tray-minimized apps, and adjacent monitor edges).
- **Draggable Settings & 16 Languages:**
  - Drag the Settings sheet across monitors by its header. Localized in `en`, `es`, `de`, `fr`, `it`, `pt`, `pl`, `cs`, `hu`, `ru`, `tr`, `vi`, `ja`, `ko`, `zh-cn`, and `zh-tw`.

---

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Win` or `Ctrl + Esc` | Open Balam Shell Start & Search |
| `Alt + Tab` | Live native compositor window switcher |
| `Win + V` | Clipboard & screenshot stash |
| `Win + A` | Quick Settings & Control Center |
| `Win + N` | Notifications in Dynamic Island Home |
| `Win + 1` .. `9` | Switch to app on the dock (`+ Shift` for new window) |
| `Win + Ctrl + V` | Per-app volume mixer & audio output switcher |

---

## Configuration

Every option updates live from **Settings**, or by editing `%LOCALAPPDATA%\BalamShell\config.toml`:

```toml
[general]
replace_taskbar = true     # Hide the native Windows taskbar while running
win_key = true             # Win key opens Balam Shell Start & Search
alt_tab = true             # Native compositor Alt+Tab switcher
clips_key = true           # Win+V opens clipboard stash
updates = false            # Opt-in update checks via Settings > About

[look]
theme = "auto"             # "auto" | "dark" | "light"
glass = "live"             # "live" | "wallpaper" | "solid"
finish = "liquid"          # "liquid" | "prism" | "obsidian" | "brutalist" | "classic"
tint = 0.05                # 0.05 (crystal clear) .. 0.95 (solid)
accent = ""                # "" (wallpaper) | "windows" | "#rrggbb"

[bar]
layout = "hybrid"          # "hybrid" (top notch + bottom dock/tray) | "classic"
notch = true               # Flush top-edge notch at y = 0
pill_in_bar = false        # Combine Dynamic Island next to the bottom dock
pill_scale = 1.0           # Independent Dynamic Island scale: 0.70 .. 1.30
classic_tray = true        # Classic Windows Liquid Glass tray
tray_style = "inline"      # "chevron" (popup ^) | "inline" (icons on bar)
hide = "covered"           # "covered" | "never" | "always"
all_screens = true         # Per-monitor dock & fullscreen isolation
magnify = true             # Parabolic dock magnification
locked = []                # Islands locked via right-click > Lock position
```

---

## Performance & Footprint

Measured live on Windows 11 x64 with dual 1080p monitors:

| Metric | Balam Shell |
|---|---|
| Executable size | **4.4 MB** (single stripped binary, zero runtime dependencies) |
| Idle CPU | **0%** (event-driven `GetMessageW` sleep, zero frame loop) |
| Idle RAM (dual monitors) | **~29 MB** main shell + **~2.4 MB** guard process |
| Active UI / preview peaks | **~45–70 MB**, trims back automatically after 3 s idle |

---

## Build from Source

Requires **Rust (`>= 1.90`)** and **Visual Studio 2022 C++ Build Tools + Windows 11 SDK**.

```powershell
git clone https://github.com/BanBalam/BalamShell-Taskbar.git
cd BalamShell-Taskbar

cargo test --workspace --locked
cargo clippy --workspace --all-targets --locked -- -D warnings

# Hardened release build (CFG, stripped, remapped paths, no PDB)
$sep = [char]0x1f
$env:CARGO_ENCODED_RUSTFLAGS = @(
  '-C', 'control-flow-guard',
  '-C', 'link-arg=/DEBUG:NONE',
  "--remap-path-prefix=$env:USERPROFILE=/u",
  "--remap-path-prefix=$pwd=/src"
) -join $sep
cargo build --release --locked -p smooth-shell

.\target\release\balam-shell.exe --try
```

---

## Architecture & Security

| Crate | Role | License |
|---|---|---|
| `crates/motion` | Interruptible physics springs (zero dependencies) | MIT / Apache-2.0 |
| `crates/shapes` | Palettes, WCAG contrast, design tokens, wallpaper sampling | MIT / Apache-2.0 |
| `crates/compose` | `Windows.UI.Composition` glass, specular rim, Direct2D WARP layers | MIT / Apache-2.0 |
| `crates/core` | Pure Win32-free state, config, layout math, and parsers | GPL-3.0 |
| `crates/platform` | Win32 windows, hooks, Bluetooth/Wi-Fi, audio, media, tray, taskbar | GPL-3.0 |
| `crates/shell` | Event-driven `GetMessageW` loop, views, guard, offline renderer | GPL-3.0 |

- Architecture invariants and tokens: [docs/DESIGN.md](docs/DESIGN.md)
- Hardening (`ASLR`, `High-Entropy VA`, `DEP/NX`, `CFG`) and security policy: [SECURITY.md](SECURITY.md)

## License & Attribution

Licensed under **GNU General Public License v3.0** ([LICENSE](LICENSE)), with `crates/motion`, `crates/shapes`, and `crates/compose` dual-licensed under MIT / Apache-2.0.
Original shell architecture created by [fursonek](https://github.com/fursonek) and the [Smooth contributors](https://github.com/fursonek/smooth).
