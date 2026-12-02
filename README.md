# macOS dotfiles

Just some settings and configs I use when setting up a new machine.

`mise.toml` declares packages, symlinks, macOS defaults and the login shell. Set up a new machine with

    curl -fsSL https://mise.run | sh
    ~/.local/bin/mise bootstrap --from https://github.com/tamlyn/.dotfiles.git --from-dir ~/.dotfiles

The checkout must live at `~/.dotfiles` because the symlinks point there. Afterwards, re-run `mise bootstrap` from `~/.dotfiles` to apply changes.

## Manual steps

### SSH key

1. Generate an SSH key `ssh-keygen -t ed25519`
2. Upload it to GitHub https://github.com/settings/keys

### Xcode

Install Xcode from the App Store
