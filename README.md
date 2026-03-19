# Portable CLI Setup

A collection of dotfiles for a consistent and robust shell environment across Linux, FreeBSD, and macOS.

## Contents

- `.bashrc`: Bash configuration with aliases, prompt, and path settings.
- `.vimrc`: Vim configuration with sensible defaults, auto-formatting, and native package loading.
- `.tmux.conf`: Basic tmux configuration for persistent sessions.
- `.screenrc`: Screen configuration as a fallback for tmux.
- `install.sh`: A robust installer that symlinks configurations and handles backups.

## Features

- **Robust Installer**: Automatically symlinks files and directories to your `$HOME`, creating backups of existing configs.
- **Vim Power**: 256-color support, trailing whitespace removal, and native Vim 8+ package management.
- **Zero Dependencies**: No plugin managers or network access required. Plugins are bundled in the repository.
- **SSH Agent Support**: Includes `update-ssh-agent-socket.sh` for maintaining SSH agent access in long-lived screen/tmux sessions.

## Installation

1.  **Clone the Repository**:
    ```bash
    git clone https://github.com/yourusername/shellstuff.git ~/shellstuff
    ```

2.  **Run the Installer**:
    ```bash
    cd ~/shellstuff
    ./install.sh
    ```

3.  **Apply Changes**:
    Restart your shell or run `source ~/.bashrc`.

## Included Vim Plugins

- `vim-go`: Go support (bundled in `.vim/pack/plugins/start/vim-go`).
- `supertab.vim`: Tab-completion in insert mode.
- `conque_term.vim`: Terminal emulator inside Vim buffers.
- `commonjs-package-json.vim`: Basic Node.js package-json support.

*Note: This repository avoids network-dependent plugin managers to ensure compatibility in restricted environments.*
