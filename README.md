Nix Aura
===

## Requirement

* Nix
* [NerdFonts](https://github.com/ryanoasis/nerd-fonts/tree/master)
    * I use JetBrians Mono with Ligature

## Install

Install "Nix"

```bash
sh <(curl -L https://nixos.org/nix/install) --daemon
```

Add below lines in `~/.config/nix/nix.conf` to enable Nix Flake

```bash
experimental-features = nix-command flakes
```

Install a preset, then add blocks the machine needs on top of it

```bash
# Everything (the macOS workstation)
nix profile install github:elct9620/nix-aura

# Light development, plus Python on this machine
nix profile install github:elct9620/nix-aura#lite github:elct9620/nix-aura#python
```

| Preset | Blocks |
|---|---|
| `default` | all blocks |
| `lite` | `common` `editor` `view` `system` `writing` `vcs` `forge` `build` `quality` `ruby` `node` |

| Layer | Blocks |
|---|---|
| Environment (`10_`) | `common` (shell) `editor` `view` `data` `system` `media` `writing` `cloud` `ml` `agent` `agent-tools` |
| Development (`11_`) | `vcs` `forge` `build` `quality` `domain` |
| Languages (`20_`) | `ruby` `node` `python` `go` `rust` `java` `godot` `formal` |

> Presets name a purpose, not a machine: a machine with extra needs installs blocks next to a preset.
>
> A package that needs a newer version than stable nixpkgs comes from nixpkgs-unstable inside its own block, with the reason beside it.

Link `.bashrc` and `.zshrc`

```bash
ln -s $HOME/.nix-profile/etc/bashrc ~/.bashrc
ln -s $HOME/.nix-profile/etc/zshrc ~/.zshrc
```

> If the `.bashrc` or `.zshrc` already exists, you can use `source $HOME/.nix-profile/etc/bashrc` to load it.

Link `nix-direnv` so `use flake` and `use nix` reuse a cached environment instead of re-evaluating on every `cd`

```bash
mkdir -p ~/.config/direnv
ln -s $HOME/.nix-profile/share/nix-direnv/direnvrc ~/.config/direnv/direnvrc
```

On macOS with the `godot` block, link the Godot export templates so the editor uses the nix-pinned build instead of downloading its own copy

```bash
rm -rf ~/Library/Application\ Support/Godot/export_templates
ln -s $HOME/.nix-profile/share/godot/export_templates ~/Library/Application\ Support/Godot/export_templates
```

> The editor recreates that directory on first launch, so it has to be removed before linking, otherwise the link lands inside it. Linking the directory itself, rather than the version inside it, keeps the link correct across Godot upgrades.

## Upgrade

Find installed profile

```bash
$ nix profile list

Index:              0
Flake attribute:    packages.x86_64-darwin.default
Original flake URL: git+file:///Users/elct9620/Workspace/nix/nix-aura
Locked flake URL:   git+file:///Users/elct9620/Workspace/nix/nix-aura
Store paths:        /nix/store/nm5bl6w9dqn9m6wvghdgbxpsjsw299b9-aura-full
```

Upgrade profile via specify index, or every installed preset and block at once

```bash
nix profile upgrade 0
nix profile upgrade --all
```

## Usage

### Neovim

The editor is `nvim`, and `EDITOR` points to it. Its configuration and plugins are built in, so nothing has to be cloned or linked. There is no `vim` alias: `vim` runs whatever the system ships.

> The former Vim setup (`overlays/0_vim.nix`, `config/vimrc`) stays in the repository as a fallback but is not installed.

### rbenv

The Nix is useful for installing tools but does not provide a good experience for developers.

To manage the Ruby development environment, the rbenv is still a better option for hosting each Ruby version standalone.

> Limitation: Nix didn't provide the `pc` file for pkg-config therefore we still need to manual provide dependency for installing ruby
>
> WIP: make `pc` file available for ruby-build or provide them via Homebrew

### TMUX

To customize the TMUX, you can edit the `~/.tmux.conf` file.

For example, you can change `uptime` to `ccmon` to display your Claude Code usage.

```conf
set -g status-right "#[fg=colour238,bg=colour234,nobold]#[fg=colour245,bg=colour238] #(ccmon --format '💰 @daily_cost / @daily_plan_usage') #[fg=colour252]#[fg=colour235,bg=colour252,bold] Time: %H:%M "
```

#### Requirements

Install `libyaml` to ensure `psych` work correctly

```bash
brew install libyaml
```
