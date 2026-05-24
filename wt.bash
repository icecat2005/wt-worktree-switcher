wt() {
  if ! command -v git >/dev/null 2>&1; then
    printf '%s\n' 'wt requires git'
    return 1
  fi

  if ! command -v fzf >/dev/null 2>&1; then
    printf '%s\n' 'wt requires fzf'
    return 1
  fi

  local repo_root
  repo_root="$(git rev-parse --show-toplevel 2>/dev/null)" || {
    printf '%s\n' 'wt must be run inside a git repository'
    return 1
  }

  local repo_parent repo_name main_repo worktrees_dir
  repo_parent="$(dirname "$repo_root")"
  repo_name="$(basename "$repo_root")"

  if [[ "$(basename "$repo_parent")" == *-worktrees ]]; then
    worktrees_dir="$repo_parent"
    repo_name="${repo_parent##*/}"
    repo_name="${repo_name%-worktrees}"
    main_repo="$(dirname "$repo_parent")/$repo_name"
  else
    main_repo="$repo_root"
    worktrees_dir="$repo_parent/${repo_name}-worktrees"
  fi

  if [[ ! -d "$worktrees_dir" ]]; then
    printf 'wt could not find %s\n' "$worktrees_dir"
    return 1
  fi

  local selected_name selected_path
  selected_name="$({
    if [[ -d "$main_repo" ]]; then
      printf '%s\n' 'main'
    fi
    find "$worktrees_dir" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null
  } | sort | fzf --prompt='worktree> ' --height=40% --reverse)"

  if [[ -z "$selected_name" ]]; then
    return 1
  fi

  if [[ "$selected_name" == 'main' ]]; then
    selected_path="$main_repo"
  else
    selected_path="$worktrees_dir/$selected_name"
  fi

  if [[ ! -d "$selected_path" ]]; then
    printf 'wt selected path no longer exists: %s\n' "$selected_path"
    return 1
  fi

  cd "$selected_path" || return 1
}
