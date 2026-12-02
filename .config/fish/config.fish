# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/tamlyn/.docker/bin"
# End of Docker Desktop section.

set --export EDITOR micro

thefuck --alias | source

eval (direnv hook fish)

alias ls="ls -laFGog"
alias watch="watch -ctn1"

set __fish_git_prompt_color_branch yellow
set __fish_git_prompt_color_upstream_ahead green
set __fish_git_prompt_color_upstream_behind red

# Autojump
[ -f /opt/homebrew/share/autojump/autojump.fish ]; and source /opt/homebrew/share/autojump/autojump.fish

# Android
set --export ANDROID $HOME/Library/Android;
set --export ANDROID_HOME $ANDROID/sdk;
set --export ANDROID_SDK_ROOT $ANDROID/sdk;
set -gx PATH $ANDROID_HOME/tools $PATH;
set -gx PATH $ANDROID_HOME/tools/bin $PATH;
set -gx PATH $ANDROID_HOME/platform-tools $PATH;
set -gx PATH $ANDROID_HOME/emulator $PATH
set -gx PATH /Applications/WebStorm.app/Contents/MacOS $PATH

# Added by Antigravity
fish_add_path /Users/tamlyn/.antigravity/antigravity/bin


# Added by Antigravity CLI installer
set -gx PATH "/Users/tamlyn/.local/bin" $PATH
# >>> mise:activate >>> managed by mise — do not edit between markers
mise activate fish | source
# <<< mise:activate <<<
