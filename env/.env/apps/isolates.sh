#!/bin/bash
ISOLATES_BIN="$HOME/.isolate/bin"
if test -d "$ISOLATES_BIN"; then
  export PATH="$PATH:$ISOLATES_BIN"
fi
