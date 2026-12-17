#!/usr/bin/env bash
# Install the uv-backed Python Jupyter kernel used by jupynvim.
# It runs in the notebook's project via `uv run`, so it uses the project's
# .venv (pyproject.toml) and still works outside projects.
set -euo pipefail

command -v uv >/dev/null 2>&1 || { echo "uv is required" >&2; exit 1; }

case "$(uname -s)" in
  Darwin) data_dir="${JUPYTER_DATA_DIR:-$HOME/Library/Jupyter}" ;;
  *) data_dir="${JUPYTER_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/jupyter}" ;;
esac

dir="$data_dir/kernels/python3"
mkdir -p "$dir"

# A real venv gives ty a valid Python prefix for the wrapper interpreter.
# The wrapper itself runs `uv run` against the notebook's project.
[ -d "$dir/venv" ] || uv venv --quiet "$dir/venv"
cat > "$dir/venv/bin/python-uv" <<'SH'
#!/bin/sh
# jupynvim probes this interpreter to give ty the kernel's site-packages.
# The kernel launch needs ipykernel; probes only need the project interpreter,
# and skipping --with there keeps uv's temporary overlay out of sys.path.
case " $* " in
  *" ipykernel_launcher "*) exec uv run --with ipykernel python "$@" ;;
  *) exec uv run python "$@" ;;
esac
SH
chmod +x "$dir/venv/bin/python-uv"

cat > "$dir/kernel.json" <<JSON
{
  "argv": ["$dir/venv/bin/python-uv", "-m", "ipykernel_launcher", "-f", "{connection_file}"],
  "display_name": "Python (uv)",
  "language": "python",
  "env": {}
}
JSON
echo "installed $dir/kernel.json"
