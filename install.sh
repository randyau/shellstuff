#!/bin/bash
# install.sh - Robust installer for shellstuff configuration

# Get the absolute path of this directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Files/Directories to symlink
ITEMS=(
    ".bashrc"
    ".vimrc"
    ".tmux.conf"
    ".screenrc"
    ".vim"
)

# Function to safely symlink a file or directory
link_item() {
    local src="$DOTFILES_DIR/$1"
    local dest="$HOME/$1"

    if [ -e "$dest" ] || [ -L "$dest" ]; then
        # If it's already a link to the right place, skip
        if [ -L "$dest" ] && [ "$(readlink "$dest")" == "$src" ]; then
            echo "Skipping $1 (already correctly linked)."
            return
        fi
        
        echo "Backing up existing $1 to $1.bak..."
        rm -rf "$dest.bak" # Remove old backup if it exists
        mv "$dest" "$dest.bak"
    fi

    echo "Linking $src to $dest..."
    ln -s "$src" "$dest"
}

# Symlink items
for item in "${ITEMS[@]}"; do
    link_item "$item"
done

# Create undo directory inside .vim if it doesn't exist
# (since .vim is now a symlink to the repo, we want to make sure the repo has it)
mkdir -p "$DOTFILES_DIR/.vim/undo"

# Special case for .bash_profile (only link if it doesn't exist)
if [ ! -f "$HOME/.bash_profile" ]; then
    echo "Creating .bash_profile..."
    ln -s "$DOTFILES_DIR/.bash_profile" "$HOME/.bash_profile"
fi

echo "Done! Restart your shell or run 'source ~/.bashrc' to apply changes."
