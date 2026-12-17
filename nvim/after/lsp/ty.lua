-- ty: Python type checker and language server.
-- Ruff handles linting and formatting (see nvim/after/lsp/ruff.lua and settings.lua).
-- ty finds the project environment itself (VIRTUAL_ENV, .venv, ...).
return {
  settings = {
    ty = {
      inlayHints = {
        variableTypes = true,
        callArgumentNames = true,
      },
    },
  },
}
