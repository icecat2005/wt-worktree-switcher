#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
install_dir="${WT_INSTALL_DIR:-$HOME/.config/wt}"
install_file="$install_dir/wt.bash"
shell_rc="${WT_SHELL_RC:-$HOME/.bashrc}"

if ! command -v git >/dev/null 2>&1; then
  printf '%s\n' 'install.sh requires git' >&2
  exit 1
fi

if ! command -v fzf >/dev/null 2>&1; then
  printf '%s\n' 'install.sh requires fzf' >&2
  exit 1
fi

mkdir -p "$install_dir"
cp "$repo_dir/wt.bash" "$install_file"

source_line="source \"$install_file\""
if [[ ! -f "$shell_rc" ]] || ! grep -Fqx "$source_line" "$shell_rc"; then
  {
    printf '\n'
    printf '%s\n' '# wt worktree switcher'
    printf '%s\n' "$source_line"
  } >> "$shell_rc"
fi

printf 'Installed wt to %s\n' "$install_file"
printf 'Restart your shell or run: source %s\n' "$shell_rc"
