#!/usr/bin/env zsh
# Symlink executable scripts from ./bin into ~/.local/bin (idempotent, non-destructive)
setopt local_options err_exit nounset pipe_fail

REPO_DIR="${0:A:h}"
TARGET_DIR="${1:-$HOME/.local/bin}"

mkdir -p "$TARGET_DIR"

for src in "$REPO_DIR"/bin/*; do
  [[ -f "$src" && -x "$src" ]] || continue
  name="${src:t}"
  dest="$TARGET_DIR/$name"

  if [[ -L "$dest" ]]; then
    current="$(readlink "$dest")"
    if [[ "$current" == "$src" ]]; then
      print "ok: $dest already linked"
      continue
    fi
    ln -sfn "$src" "$dest"
    print "updated: $dest -> $src"
  elif [[ -e "$dest" ]]; then
    print -u2 "skip: $dest exists and is not a symlink (remove manually to replace)"
  else
    ln -s "$src" "$dest"
    print "linked: $dest -> $src"
  fi
done

if [[ ":$PATH:" != *":$TARGET_DIR:"* ]]; then
  print ""
  print "Note: add $TARGET_DIR to your PATH in ~/.zshrc:"
  print "  export PATH=\"$TARGET_DIR:\$PATH\""
fi
