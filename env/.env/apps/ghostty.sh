#!/bin/bash
# shellcheck shell=bash

# macOS's /bin/bash needs Ghostty's shell integration loaded manually.
if [[ $- == *i* && -n "${GHOSTTY_RESOURCES_DIR:-}" ]] &&
  [[ -r "$GHOSTTY_RESOURCES_DIR/shell-integration/bash/ghostty.bash" ]] &&
  ! declare -F __ghostty_precmd >/dev/null; then
  # shellcheck disable=SC1091
  builtin source "$GHOSTTY_RESOURCES_DIR/shell-integration/bash/ghostty.bash"
fi
