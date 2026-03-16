# shellstuff

Modern, semi-portable bash/vim/tmux/screen setup for Linux and FreeBSD.

## Contents
- `install.sh`: Automated installer script (symlinks files and creates directories).
- `.bashrc`: Bash configuration with git integration, SSH agent handling, and huge history.
- `.vimrc`: Vim configuration with sensible defaults, auto-formatting, and plugin support.
- `.tmux.conf`: Minimalist tmux config mimicking classic `screen` behavior.
- `.screenrc`: Legacy screen configuration.
- `update-ssh-agent-socket.sh`: Helper script to find existing SSH agent sockets.

## Features
- **Modern History:** 50k+ command history with instant saving and duplicate ignoring.
- **Smart Aliases:** Automatically uses modern tools (`eza`, `bat`, `rg`, `fd`) if they are installed.
- **SSH Agent:** Smart discovery of existing agent sockets to prevent redundant processes.
- **Vim Power:** 256-color support, trailing whitespace removal, and vim-plug integration.

## Installation
1.  **Clone/Download** this repo to `~/shellstuff`.
2.  **Run the installer**:
    ```bash
    cd ~/shellstuff
    ./install.sh
    ```
3.  **Install Vim Plugins**: Open vim and run:
    ```vim
    :PlugInstall
    ```

## Tmux Usage (mimics screen)
- **Prefix:** `Ctrl-a`
- **Last Window:** `C-a C-a`
- **Switch Window:** `C-a [number]`
- **Scrollback/Copy Mode:** `C-a [` (Navigate with Vim keys, `q` to exit)

## Recommended Modern Tools
The `.bashrc` will automatically use these if they are in your `$PATH`:
- **eza**: A modern replacement for `ls` ([github.com/eza-community/eza](https://github.com/eza-community/eza))
- **bat**: A `cat` clone with syntax highlighting ([github.com/sharkdp/bat](https://github.com/sharkdp/bat))
- **ripgrep (rg)**: A faster `grep` ([github.com/BurntSushi/ripgrep](https://github.com/BurntSushi/ripgrep))
- **fd**: A simple, fast alternative to `find` ([github.com/sharkdp/fd](https://github.com/sharkdp/fd))
- **fzf**: Fuzzy finder for history (`Ctrl-R`) and files ([github.com/junegunn/fzf](https://github.com/junegunn/fzf))

## Machine-Specific Customization
If you need aliases or exports that only apply to a specific machine, create a `~/.bashrc_local` file. The main `.bashrc` is configured to ignore it (keeping it out of your portable setup), but you can manually add a source line if desired.

## FreeBSD Notes
On FreeBSD, ensure `bash` is installed (`pkg install bash`). You may need to change your shell:
```bash
chsh -s /usr/local/bin/bash
```
