# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Personal dotfiles for bash, git, tmux, Neovim, oh-my-posh and Home Manager. These files are **live**: most are symlinked or sourced from this checkout, so an edit affects the next shell or Neovim instance immediately. The user types on Dvorak, so key mappings that look odd are usually deliberate.

## Commands

There is no build or test suite. Validate changes with:

```bash
nvim --headless "+messages" +qa                    # start Neovim with this config; no output means no errors
nvim --headless --startuptime /dev/stdout +qa      # show which files are sourced, and in what order
bash -n .bashrc                                    # syntax check
shellcheck .bashrc install.sh                      # has existing findings; look only for new ones
home-manager switch -b backup                      # apply home.nix (changes the user's environment)
```

`install.sh` is for bootstrapping a new machine and describes itself as untested. It uses `sudo apt` and runs `rm -r ~/.fonts`; don't run it to test a change.

## How files get loaded

The repo must live at `~/.config/personal`; that path is hardcoded in several files.

- `home.nix` is symlinked into `~/.config/home-manager/`. It installs the packages (including Neovim, language servers and formatters) from nixos-unstable. Home Manager generates `~/.bashrc`, which sources this repo's `.bashrc`. Its tmux config sources `.tmux.conf`, which is also symlinked to `~/.tmux.conf`.
- `git_config` is the entry point, symlinked to `~/.config/git/config`. It includes `.gitconfig` (the actual settings and aliases) and then `~/.config/git/secrets`, which is outside the repo. Put secrets there, never in `.gitconfig`.
- `.gitignore_global` is the user's global ignore file, not this repo's own. It applies here too.
- `.bashrc` sources `~/.extend.bashrc`, if present, for machine-local additions. `prompt_regular` and `prompt_large` switch between `oh-my-posh.json` and `oh-my-posh-large.json`; the large one relies on environment variables set by `_posh_git_context`.
- `remote/` has separate, minimal configs for remote machines. They are not derived from the main ones.
- `bashmarks` is recorded as a gitlink, but there is no `.gitmodules`, so submodule commands won't populate it. `.bashrc` uses the copy in `bin/bashmarks.sh`.

## Neovim (`nvim/`, symlinked to `~/.config/nvim`)

Uses the built-in `vim.pack` plugin manager and other recent APIs (currently on v0.13), not lazy.nvim. There are two layers:

1. `init.lua` explicitly requires the `lua/vanilla/` modules: settings, mappings, commands and autocommands that need no third-party plugins. A new module there must be added to `init.lua`. The leader is set here, before plugins load. The logic behind mappings lives in `lua/helper_functions/`.
2. `plugin/**/*.lua` is then sourced automatically by Neovim, in alphabetical path order. Each file is self-contained: it calls `vim.pack.add`, runs the plugin's setup, and defines that plugin's keymaps. Adding a plugin means adding a file; there is no registry.

Things to know:

- Plugin sources use `gh:owner/repo`, which only resolves through the `url.insteadOf` rule in `.gitconfig`.
- `nvim-pack-lock.json` is maintained by `vim.pack` and committed; don't edit it by hand.
- When adding a new `<leader>` prefix, register its group in `plugin/which-key.lua`. Mapping descriptions mark the mnemonic letters in brackets, e.g. `[P]ersonal [Y]ank [F]ilename`.
- `plugin/conform.lua` formats on save, except for the filetypes listed in `disable_filetypes`. It names `luaformatter` for Lua, which conform does not recognise, so Lua falls back to LSP formatting.
- The comment at the top of `init.lua` is the user's to-do list for this config.
