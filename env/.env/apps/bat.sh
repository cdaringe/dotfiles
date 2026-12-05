#!/usr/bin/env bash
# shellcheck shell=bash
if command_exists bat; then
  alias cat='bat'
elif command_exists batcat; then
  alias cat='batcat'
fi

#BAT_CONFIG_DIR="$(bat cache --config-dir)"
