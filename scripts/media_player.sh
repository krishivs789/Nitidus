#!/bin/bash
# media_player.sh - Play video in Kitty terminal using mpv

if [ -z "$1" ]; then
    echo "Usage: play <video_file>"
    exit 1
fi

# We use mpv's kitty video output driver
# This requires mpv to be compiled with kitty/sixel support
mpv --vo=kitty "$1"
