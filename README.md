# wt worktree switcher

`wt` is a small Bash helper for jumping between a repo's main checkout and sibling worktrees with `fzf`.

It expects this layout:

```text
projects/
  my-repo/
  my-repo-worktrees/
    issue-01/
    issue-02/
```

From `my-repo`, `issue-01`, or `issue-02`, run:

```bash
wt
```

The picker shows:

```text
main
issue-01
issue-02
```

Selecting `main` changes directory to `my-repo`. Selecting a worktree changes directory to `my-repo-worktrees/<name>`.

## Requirements

- Linux
- Bash
- Git
- fzf

Fedora:

```bash
sudo dnf install git fzf
```

Ubuntu/Debian:

```bash
sudo apt install git fzf
```

## Install

Clone this repo, then run:

```bash
./install.sh
```

The installer copies `wt.bash` to:

```bash
~/.config/wt/wt.bash
```

and appends this line to `~/.bashrc` if missing:

```bash
source "$HOME/.config/wt/wt.bash"
```

Reload your shell:

```bash
source ~/.bashrc
```

## Custom install paths

Use environment variables if needed:

```bash
WT_INSTALL_DIR="$HOME/.local/share/wt" WT_SHELL_RC="$HOME/.bashrc" ./install.sh
```

## Warp

Warp workflows can run `wt` as a command. Warp is only the launcher; the picker UI comes from `fzf` inside the terminal.

Example local workflow command:

```bash
wt
```

## Test

```bash
./test/wt-tests.bash
```

Expected output:

```text
PASS: wt tests
```
