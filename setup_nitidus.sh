#!/bin/bash
# setup_nitidus.sh - All-in-one installation and setup for the Nitidus environment

set -e

echo "🌌 Initializing Nitidus Setup..."

# 1. Dependency Detection and Installation
if [ -f /etc/arch-release ]; then
    echo "📦 Arch Linux detected. Installing dependencies via pacman..."
    sudo pacman -S --needed hyprland kitty nvim btop yazi mpv wireplumber \
        git base-devel cmake curl
elif [ -f /etc/fedora-release ]; then
    echo "📦 Fedora detected. Installing dependencies via dnf..."
    sudo dnf install hyprland kitty neovim btop yazi mpv wireplumber \
        git cmake gcc-c++ curl
else
    echo "⚠️  Unsupported or unknown distribution. Please ensure hyprland, kitty, nvim, btop, yazi, and mpv are installed."
fi

# 2. Local AI Setup (llama.cpp)
NITIDUS_AI_DIR="$HOME/.local/share/nitidus/ai"
mkdir -p "$NITIDUS_AI_DIR"

if [ ! -f "$NITIDUS_AI_DIR/llama-cli" ]; then
    echo "🧠 Setting up local AI engine (llama.cpp)..."
    cd /tmp
    git clone https://github.com/ggerganov/llama.cpp
    cd llama.cpp
    cmake -B build
    cmake --build build --config Release -j$(nproc)
    cp build/bin/llama-cli "$NITIDUS_AI_DIR/"
    echo "✅ AI engine installed to $NITIDUS_AI_DIR"
fi

# 3. Model Download (Qwen 0.5B GGUF)
MODEL_URL="https://huggingface.co/Qwen/Qwen2.5-Coder-0.5B-Instruct-GGUF/resolve/main/qwen2.5-coder-0.5b-instruct-q4_k_m.gguf"
MODEL_PATH="$NITIDUS_AI_DIR/qwen-0.5b.gguf"

if [ ! -f "$MODEL_PATH" ]; then
    echo "📥 Downloading Qwen-0.5B model (~350MB)..."
    curl -L "$MODEL_URL" -o "$MODEL_PATH"
    echo "✅ Model downloaded."
fi

# 4. Configuration Deployment
echo "📁 Deploying configuration files..."
NITIDUS_SRC=$(pwd)

mkdir -p "$HOME/.config/hypr" "$HOME/.config/kitty" "$HOME/.local/bin"

# Copy or symlink configs
cp "$NITIDUS_SRC/hypr/hyprland.conf" "$HOME/.config/hypr/"
cp "$NITIDUS_SRC/kitty/"* "$HOME/.config/kitty/"
cp "$NITIDUS_SRC/scripts/media_player.sh" "$HOME/.local/bin/play"
cp "$NITIDUS_SRC/scripts/nitidus-prompt.sh" "$HOME/.local/bin/?"

chmod +x "$HOME/.local/bin/play" "$HOME/.local/bin/?"

# 5. Shell Integration
SHELL_RC=""
if [ -n "$ZSH_VERSION" ] || [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ] || [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
fi

if [ -n "$SHELL_RC" ]; then
    if ! grep -q "scripts/aliases.sh" "$SHELL_RC"; then
        echo "🔗 Linking aliases to $SHELL_RC..."
        echo "source $NITIDUS_SRC/scripts/aliases.sh" >> "$SHELL_RC"
    fi
fi

echo "🚀 Setup Complete!"
echo "Run 'Hyprland' to enter the Nitidus void."
echo "Use '?' followed by your request to talk to the local AI."
