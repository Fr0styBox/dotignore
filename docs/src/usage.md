# Creating ignore files

```sh
ign python macos              # create or update ./.gitignore
ign python --append           # update an existing file without the prompt
ign -p global:vim             # print only
ign --dry-run node            # show the change as a diff
ign -g macos                  # Git's global excludes file
```

## Finding templates

```sh
ign list                      # every template
ign list global               # one scope: root, global or community
ign search jet                # names containing "jet"
```

A template is named `NAME` or `SCOPE:NAME`. Names ignore case. Without a scope, `ign` prefers an exact-case
match, then `root`, `global` and `community`, and tells you about any other matches.

## Existing files

Each template is written between two marker lines:

```text
# >>> ign: global:macOS >>>
.DS_Store
# <<< ign: global:macOS <<<
```

Running `ign` again replaces what is between them and leaves everything else as it was. Don't edit the
marker lines: `ign` uses them to find the section. Put your own rules outside them.

When the file exists and would change, `ign` asks what to do:

| Choice | Result |
|---|---|
| append | add or refresh the sections |
| override | replace the whole file |
| print | show the current file, change nothing |
| cancel | change nothing |

In a script there is no terminal to ask, so pass `--append` or `--force`. `--force` discards the whole file.

If any name is unknown, nothing is written.

## The global excludes file

`-g` writes to the file named by Git's `core.excludesFile`. If that isn't set, it uses
`~/.config/git/ignore`, or `$XDG_CONFIG_HOME/git/ignore`, which Git reads by default.
