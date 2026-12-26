# Neovim config

One config, several machines. `lua/core/profiles.lua` picks a profile at startup
and lists the plugins each one loads:

| Profile | When | Plugins |
| --- | --- | --- |
| `macos` | macOS | everything + databases |
| `linux`, `wsl` | Linux / WSL2 | everything |
| `windows` | native Windows | hand-picked list |
| `minimal` | host `cor089z02` | completion and clipboard only |
| `vscode` | vscode-neovim, any OS | none, only options and keymaps |

Try another profile with `NVIM_PROFILE=windows nvim`. Language server settings
are in `after/lsp/<server>.lua`.

## Slow startup on Windows

Measure with `nvim --startuptime startup.log`. To see whether the config is the
cause at all, compare with `nvim --clean`: if that is also slow, the time is
going to security software scanning Neovim itself, and WSL is the better fix.

## WSL2

- Keep repos in the Linux filesystem (`~/src`), not `/mnt/c`, which is slow for
  git, grep and language servers. Windows apps can open them at `\\wsl$\`.
- For a fast, Unicode-safe clipboard, link the `win32yank.exe` that ships in
  Neovim for Windows' `bin` folder:
  `ln -s "/mnt/c/path/to/Neovim/bin/win32yank.exe" ~/.local/bin/`
- Open a Windows path in WSL Neovim from PowerShell (add to `$PROFILE`):

  ```powershell
  function wvim([string]$Path = '.') {
    $item = Get-Item $Path
    if ($item.PSIsContainer) { wsl.exe --cd $item.FullName -- nvim }
    else { wsl.exe --cd $item.DirectoryName -- nvim $item.Name }
  }
  ```
- In VS Code, `"vscode-neovim.useWSL": true` runs the extension's Neovim in WSL.

## Windows

`cd %localappdata%`

`git clone --recurse-submodules git@github.com:kqtran-dev/nvim.git`

### dependencies

`scoop install neovim`
`scoop install fd`
`scoop install fzf`
`scoop install jq`
`scoop install ripgrep`
`scoop install rustup`
`winget install Microsoft.VisualStudio.2022.BuildTools --force --override "--wait --passive --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64 --add Microsoft.VisualStudio.Component.Windows10SDK"`


## Linux
`stow -d ~/.config -t ~ nvim`

If using AppImage:

dlopen(): error loading libfuse.so.2

AppImages require FUSE to run.

`sudo apt install fuse libfuse2`

### requirements
#### mason
`sudo apt install npm`
`sudo apt install make`
`sudo apt install nodejs`

#### treesitter parsers
`sudo apt install clang` plus the `tree-sitter` CLI

#### picker
`sudo apt install ripgrep fd-find`
