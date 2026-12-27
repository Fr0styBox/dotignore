# Updates and offline use

`ign` has a copy of the templates built in. Newer ones are downloaded from
[github/gitignore](https://github.com/github/gitignore) and cached. `ign` uses whichever of the two is newer.

## Automatic refresh

When the templates are more than 7 days old, adding, listing or searching first checks for new ones. If that
fails, `ign` prints a warning and carries on with the local copy. A failed check still counts, so the next
automatic try is one interval later. `ign update` tries at once.

## Controlling it

| Setting | Automatic refresh | `ign update` |
|---|---|---|
| default | yes | yes |
| `update.auto = false` | no | yes |
| `offline = true` | no | refused |

```sh
ign config set update.max_age_days 14
ign config set update.auto false
ign config set offline true
```

For a single run, use `ign --offline python`, or put the flag after a subcommand: `ign list --offline`.
Setting `IGN_NO_AUTO_UPDATE=1` turns off the automatic refresh only.

With `offline = true`, templates change only when you upgrade `ign`, apart from any already cached. It is a
personal preference, not an enforced policy.

## The cache

Downloads are kept in `$XDG_CACHE_HOME/dotignore`, else `%LOCALAPPDATA%\dotignore` on Windows,
else `~/.cache/dotignore`. It is safe to delete.

## Where the built-in templates come from

The archive in the binary is made with `git archive` from a commit of `github/gitignore`; `ign --version`
shows which. Every change to it is compared with that commit by CI, and a scheduled job proposes a newer one
each quarter.
