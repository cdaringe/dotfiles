#!/bin/bash
# shellcheck shell=bash
# shellcheck disable=SC1091
. "$HOME"/.env/dotfiles_util.sh

export PATH="$HOME/.local/bin:/usr/local/sbin:$PATH"

# Login shells started by services need Node without interactive app setup.
if [[ $- != *i* ]]; then
  if [[ -x "$HOME/.local/share/fnm/fnm" ]]; then
    export PATH="$HOME/.local/share/fnm:$PATH"
  fi
  if command_exists fnm && ! command_exists node; then
    eval "$(fnm env --shell bash)"
  fi
  return 0
fi

ts "load_/etc/bashrc"
if [ -f /etc/bashrc ]; then . /etc/bashrc; fi

# bash specific aliases
if [ -f ~/.bash_aliases ]; then . "$HOME"/.bash_aliases; fi

# load all env, apps, & aliases files
. "$HOME"/.env/apps_pre.sh

## env
for file in "$HOME"/.env/env/*.sh; do
  ts "load_env_$file"
  # shellcheck disable=SC1090
  . "$file"
done

# ## apps
for file in ~/.env/apps/*.sh; do
  ts "load_apps_$file"
  # shellcheck disable=SC1090
  . "$file"
done

# # load untracked files ;)
ts "load_secrets"
if [ -f ~/.secrets.sh ]; then . "$HOME"/.secrets.sh; fi
ts "load_work"
if [ -f "$HOME"/.work.sh ]; then . "$HOME"/.work.sh; fi
ts "env_post"
. "$HOME"/.env/env_post.sh
ts "apps_app"
. "$HOME"/.env/apps_post.sh

ts "done"
tsflush

