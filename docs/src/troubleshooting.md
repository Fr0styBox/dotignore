# Troubleshooting

## `ign` does something else

Run `type ign` (or `Get-Command ign` in PowerShell). A shell function with that name is usually defined in
your shell startup file; remove it so the binary on your `PATH` runs instead.

## `.gitignore exists; pass --append or --force`

There is no terminal to ask in, as in a script or CI job. Choose one of the two flags.

## `section ... has no end marker`

A marker line was removed or edited. Restore the matching `# >>> ign:` or `# <<< ign:` line, or delete both
and run `ign` again.

## The same template appears twice

The older section's markers were changed, so `ign` could not find it and added a new one. Delete the old copy.

## A file is still tracked by Git

Ignore rules don't apply to files Git already tracks. Untrack it, keeping it on disk:

```sh
git rm --cached <file>
```

`git check-ignore -v <file>` shows which rule ignores a file.

## `could not refresh templates`

`ign` used the local copy. Check your connection or set `HTTPS_PROXY`. To stop trying, see
[Updates and offline use](updates.md).

## `config file ... does not exist`

A custom config file set with `ign config set-path` has moved. Run `ign config init` to recreate it there, or
`ign config reset-path`.
