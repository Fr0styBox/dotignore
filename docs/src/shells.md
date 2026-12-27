# Shell setup

Homebrew installs completions for bash, zsh and fish. See
[Homebrew's shell completion guide](https://docs.brew.sh/Shell-Completion) if they don't load. For other
installs, use the steps below.

## zsh

After `compinit` in `~/.zshrc`:

```sh
source <(ign completions zsh)
```

### Oh My Zsh

For completions, you can use the plugin in this repository: copy `shell/dotignore.plugin.zsh` to
`$ZSH_CUSTOM/plugins/dotignore/` and add `dotignore` to `plugins=(...)`.

## bash

```sh
source <(ign completions bash)
```

## fish

```sh
ign completions fish > ~/.config/fish/completions/ign.fish
```

## PowerShell

Add to `$PROFILE`:

```powershell
ign completions powershell | Out-String | Invoke-Expression
```

## Elvish

`ign completions elvish` prints a script to load from `rc.elv`.

## Man pages

Homebrew installs them, so `man ign` works. Otherwise:

```sh
ign man ./man
man ./man/ign.1
```
