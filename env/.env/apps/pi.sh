#!/bin/bash
export OPS_PI="$HOME/src/factory-ops/node_modules/.bin/pi"

if [[ -x "$OPS_PI" ]]; then
  alias pi='$OPS_PI'
fi
