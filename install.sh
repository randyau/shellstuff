#!/bin/bash
# install.sh - Robust installer for shellstuff configuration

# Get the absolute path of this directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Files to symlink
FILES=(
    ".bashrc"
    ".vimrc"
    ".tmux.conf"
    ".screenrc"
)

# Function to safely symlink a file
link_file() {
    local src="$DOTFILES_DIR/$1"
    local dest="$HOME/$1"

    if [ -f "$dest" ] || [ -L "$dest" ]; then
        echo "Backing up existing $1 to $1.bak..."
        mv "$dest" "$dest.bak"
    fi

    echo "Linking $src to $dest..."
    ln -s "$src" "$dest"
}

# Create necessary directories
echo "Creating Vim directories..."
mkdir -p "$HOME/.vim/autoload"
mkdir -p "$HOME/.vim/plugged"
mkdir -p "$HOME/.vim/undo"

# Symlink files
for f in "${FILES[@]}"; do
    link_file "$f"
done

# Special case for .bash_profile (only link if it doesn't exist)
if [ ! -f "$HOME/.bash_profile" ]; then
    echo "Creating .bash_profile..."
    ln -s "$DOTFILES_DIR/.bash_profile" "$HOME/.bash_profile"
fi

echo "Done! Restart your shell or run 'source ~/.bashrc' to apply changes."
