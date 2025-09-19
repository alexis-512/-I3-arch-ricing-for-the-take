#!/bin/bash

  wallpaper="$(cat "${HOME}/.fehbg" | awk -F "'" '{print $2}')"

  # Apply pywal color scheme to desktop
  wal -i $wallpaper

