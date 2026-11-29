# Per-machine Rex settings

`machine.lua` names this machine by the first label of the Rex server's
Tailscale hostname, or by the short host name (`uname -n`) when built-in
Tailscale is off.

- macOS: Rex.app → Tailscale settings → Tailnet Hostname
- Linux: `rex server install -- --tailscale --tailscale-hostname <name>`
  (turn Tailscale off first to rename a running node)

If `machines/<name>.lua` exists it overrides the defaults in `machine.lua`;
otherwise the defaults are used (projects under `~/src`, ghq layout).

```lua
-- machines/work-mac.lua
return { projects = { worktrees = "~/work/.worktrees" } }
```

The project list and last choices live in `$XDG_STATE_HOME/rex/projects.json`
(default `~/.local/state/rex/projects.json`), so each machine keeps its own.
