#!/bin/sh

set -e

DOTFILES="$HOME/.dotfiles"
DOTFILES_BACKUP="$HOME/.dotfiles_backup"

cd "$HOME"

dots() {
    /usr/bin/git --git-dir="$DOTFILES" --work-tree="$HOME" "$@"
}

mkdir -p "$DOTFILES_BACKUP"

# Find files that would conflict with the dotfiles checkout.
# Back them up while preserving their directory structure.
dots checkout 2>&1 |
    awk '/^\s+\./ {print $1}' |
    while IFS= read -r file; do
        [ -e "$file" ] || continue

        mkdir -p "$DOTFILES_BACKUP/$(dirname "$file")"
        cp -a -- "$file" "$DOTFILES_BACKUP/$file"
    done

# Force the dotfiles checkout over the existing files.
dots checkout -f

# Install fish plugins from fish_plugins (tide), then apply the tide prompt style.
# To regenerate the style line: run `tide configure`, press p at the end, paste the result here.
if command -v fish >/dev/null && fish -c 'type -q fisher'; then
    fish -c 'fisher update' </dev/null
    fish -c "tide configure --auto --style=Classic --prompt_colors='True color' --classic_prompt_color=Dark --show_time='12-hour format' --classic_prompt_separators=Vertical --powerline_prompt_heads=Sharp --powerline_prompt_tails=Slanted --powerline_prompt_style='Two lines, character and frame' --prompt_connection=Disconnected --powerline_right_prompt_frame=No --prompt_connection_andor_frame_color=Darkest --prompt_spacing=Sparse --icons='Many icons' --transient=Yes"
else
    echo "fish/fisher not installed; run scripts/install.sh, then re-run this script to set up tide." >&2
fi
