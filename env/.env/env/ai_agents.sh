#!/bin/bash
# shellcheck shell=bash

alias install_agent_pi='npm install --global @earendil-works/pi-coding-agent@latest && pi update --extensions'
alias install_agent_codex='npm install --global @openai/codex@latest'

# pi-clm global context-management steering
export PI_CLM_STEERING="$HOME/.pi/agent/npm/node_modules/@lolipopshock/pi-clm/steering/house-brief.md"
alias pi_settings="${EDITOR:-code} ~/.pi/agent/settings.json"
