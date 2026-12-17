-- Jupyter notebooks: jupynvim edits .ipynb directly, runs kernels, renders
-- outputs/images, and attaches the configured LSP servers (ty, ruff) to cells.
--
-- Python notebooks use the uv-backed `python3` kernelspec installed by
-- nvim/scripts/setup-python.sh. Its wrapper launches `uv run --with ipykernel`,
-- so it follows the project's .venv (uv) and works outside projects too.
require("jupynvim").setup({
  -- uv venvs ship without pip, so don't let jupynvim try its pip-based
  -- ipykernel auto-install into a project .venv. The uv kernelspec handles it.
  auto_venv = false,
})
