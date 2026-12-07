#!/usr/bin/env bash
cliphist list | wofi --dmenu --prompt "clipboard" | cliphist decode | wl-copy
