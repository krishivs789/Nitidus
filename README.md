# Nitidus 🌌

A keyboard-centric, terminal-first Linux desktop environment styled after the Gemini CLI. Powered by Hyprland and Kitty, with local AI for natural language intent translation.

## 🌟 Core Philosophy
- **No Mouse**: Designed for 100% keyboard operation.
- **No Browser**: Images and videos render directly inside the terminal.
- **Local AI**: Natural language processing happens on-device using ultra-small models—no cloud required.
- **Neon Aesthetic**: High-contrast, transparent, and vibrant Gemini-inspired theme.

## 🛠️ Stack
- **Compositor**: Hyprland (Wayland)
- **Primary Interface**: Kitty Terminal (fullscreen, undecorated)
- **AI Intent Layer**: `llama.cpp` + `Qwen2.5-Coder-0.5B`
- **File Manager**: `yazi`
- **Editor**: `nvim`
- **Media**: `kitty +kitten icat` (images) & `mpv --vo=kitty` (video)
- **Monitoring**: `btop`
- **Network/Audio**: `impala` & `wiremix`

## 🖥️ Minimum System Requirements
Since the entire environment is TUI-based and uses a quantized 0.5B parameter model, the requirements are exceptionally low.

| Component | Minimum Requirement | Recommended |
| :--- | :--- | :--- |
| **CPU** | Dual-core x86_64 / ARM64 | Quad-core (for smoother video/AI) |
| **RAM** | 2 GB Total | 4 GB+ (for many splits/tabs) |
| **GPU** | Integrated (Wayland support) | Any GPU with OpenGL/Vulkan |
| **Disk** | ~1 GB (including AI model) | SSD for fast tool startup |
| **OS** | Any Linux (Wayland capable) | Arch / Fedora / Alpine |

## ⌨️ Quick-Start Keybinds

### Navigation (Ctrl+A Prefix)
- `Ctrl+a, s/v`: Horizontal/Vertical Split
- `Ctrl+a, Arrow Keys`: Move Focus
- `Ctrl+a, x`: Close Split
- `Ctrl+a, c`: New Tab (Workspace)

### Local AI Intent (`?`)
Instead of remembering commands, just ask:
- `? open my notes in nvim`
- `? watch the video in downloads`
- `? check my battery`

## 📦 Installation
The easiest way to get started is to use the all-in-one setup script:

```bash
chmod +x setup_nitidus.sh
./setup_nitidus.sh
```

This script will install dependencies (Arch/Fedora), compile the AI engine, download the model, and link your configs.

### Manual Installation
1. Clone the Nitidus config files to `~/.config/`.
2. Install `hyprland`, `kitty`, `mpv`, `btop`, `yazi`, `neovim`.
3. Download the `Qwen2.5-Coder-0.5B-GGUF` model.
4. Scale up into the void.
