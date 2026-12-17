# nvim

Neovim 0.13+。helix の体験（テーマ・LSP・UI・キー）を移植した構成。

## 設定はどこにあるか

| 何を | どこで |
| --- | --- |
| 普段の設定（テーマ、行番号、フォーマット、LSPのon/off など） | `:Settings`（`<space>,`）→ `settings.json` に保存 |
| プロジェクト固有の設定 | `:Settings` で `<Tab>` → `<project>/.nvim/settings.json` |
| 設定項目とデフォルト値 | `lua/config/settings.lua` |
| プラグイン | `lua/config/plugins.lua`（バージョンは `nvim-pack-lock.json`） |
| LSP サーバーごとの設定 | `after/lsp/<name>.lua` |
| キーマップ | `lua/config/keymaps.lua` |

`settings.json` はデフォルトとの差分だけを持つので、`git diff` を見れば何を変えたか分かります。
これ以外の場所に状態は残りません（Mason なし、`vim.pack` が宣言にないプラグインをディスクから消す）。

## LSP

プロジェクト優先で解決します。

- バイナリ: `<root>/node_modules/.bin` → `<root>/.venv/bin` → `<root>/venv/bin` → `$PATH`
- 設定: lspconfig のデフォルト < `after/lsp/<name>.lua` < `settings.json` の `lsp.config` < `.nvim/settings.json` の `lsp.config`

グローバルなサーバーは dotfiles の `flake.nix`（CLI ツール全体と同じ env）で管理しています（`~/.nix-profile/bin` に入る）。

```sh
nix profile install .#cli                        # 初回（dotfiles のルートで）
nix flake update && nix profile upgrade cli      # 更新
```

プロジェクト専用のサーバーは、そのプロジェクトの devShell に入れて direnv の `use flake` で読み込めば、PATH の先頭に来るのでグローバルより優先されます。
`:Settings` の LSP 欄で、各サーバーがどこから見つかったか (✓ パス / ✗) を確認できます。

```json
// <project>/.nvim/settings.json の例
{
  "lsp": {
    "servers": { "ruff": false },
    "config": { "ty": { "settings": { "ty": { "inlayHints": { "variableTypes": false } } } } }
  },
  "format": { "by_ft": { "python": ["black"] } }
}
```

プロジェクトのファイルは初回に信頼するか聞かれます（`vim.secure`）。

## 言語サポート

| 言語 | LSP | フォーマッタ |
| --- | --- | --- |
| Python (uv) | `ty`, `ruff` | `ruff format` |
| Scala 3 | `metals` | `scalafmt` |
| C / C++ | `clangd` | `clang-format` |
| Zig | `zls` | `zig fmt` |
| Rust | `rust-analyzer` | `rustfmt` |

Treesitter のパーサーは、そのファイルタイプを初めて開いたときにインストールされます。
Scala は `.scalafmt.conf` があればそれを使い、なければ Scala 3 のデフォルト設定で整形します。
`metals` は `cs install metals` で 1.6.9 以上にしてください（以前の版は Neovim で file watcher の glob エラーを出します）。

## Jupyter

初回だけ `python3` カーネルを登録します（`uv` と `ipykernel` は実行時に uv が用意します）。

```sh
nvim/scripts/setup-python.sh
```

`.ipynb` を開くとカーネルが起動し、`ty` と `ruff` もノートブックに接続します。セルの実行は `<leader>nr` / `<S-CR>`、全セルは `<leader>nR`、カーネル選択は `<leader>nK` です。

## テーマ

`colors/*.lua` は `helix/themes/*.toml` から生成しています。配色は `scripts/gen-palette-helix-themes.py` の表で管理しているので、表を編集したら helix と nvim の両方を再生成してください。

```sh
python3 scripts/gen-palette-helix-themes.py | xargs python3 nvim/scripts/helix2nvim.py
```

ほかの helix テーマを nvim に移すときは、`python3 nvim/scripts/helix2nvim.py <name>` のように名前を指定します。

`mitchell-hashimoto-dark`（本人の vim 設定の One Half Dark）と `jeff-dean-dark`（Emacs のダーク背景の標準配色）は生成ではなく手書きなので、直接編集してください。

## プラグイン

- 更新: `:lua vim.pack.update()`（差分を確認して `:write` で適用）
- 追加/削除: `lua/config/plugins.lua` を編集して再起動

## キー（helix の space モード相当）

`<space>f` ファイル / `b` バッファ / `/` grep / `s` `S` シンボル / `d` `D` 診断 / `a` コードアクション / `r` リネーム / `k` ホバー / `e` エクスプローラ / `'` 直前のピッカー / `?` コマンド / `F` フォーマット / `,` 設定

`gd` `gD` `gy` `gi` `gr` 定義などへ移動、`gl` 診断フロート、`<A-j>` `<A-k>` 行移動、`<space>gg` lazygit、`<space>gd` lazydocker
