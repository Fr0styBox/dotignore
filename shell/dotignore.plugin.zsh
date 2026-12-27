# dotignore: completions for the `ign` binary. All behaviour lives in the binary.
if (( $+functions[ign] )); then
  print -u2 "dotignore: an 'ign' function is shadowing the binary."
elif (( ! $+commands[ign] )); then
  print -u2 "dotignore: 'ign' is not on PATH."
elif (( $+functions[compdef] )); then
  source <(command ign completions zsh)
fi
