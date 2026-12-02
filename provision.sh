#!/bin/sh
set -e

curl -fsSL https://mise.run | sh

~/.local/bin/mise bootstrap \
  --from https://github.com/tamlyn/.dotfiles.git \
  --from-dir ~/.dotfiles
