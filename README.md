# macOS dotfiles

Just some settings and configs I use when setting up a new machine.

Execute with

    bash <(curl -s https://raw.githubusercontent.com/tamlyn/.dotfiles/master/provision.sh)

This installs mise and runs `mise bootstrap` against `mise.toml`, which declares packages, symlinks, macOS defaults and the login shell. Re-run `mise bootstrap` from `~/.dotfiles` after changing it.

## Manual steps

### SSH key

1. Generate an SSH key `ssh-keygen -t ed25519`
2. Upload it to GitHub https://github.com/settings/keys

### Xcode

Install Xcode from the App Store
