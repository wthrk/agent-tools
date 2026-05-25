# agent-tools

Claude/Codex の共有可能な環境設定を同期・検証する CLI。

## 管理対象

このリポジトリを正本として、次を管理します。

- `skills/`
- `settings.json`
- `plugins/`（任意）
- `global/CLAUDE.md`
- `global/hooks/`
- `codex/config.toml`
- `codex/agents/`
- `config.yaml`（同期制御）
- `claude_mcp_servers`（`config.yaml`）

## 非管理対象

以下はローカル専用です。

- secrets
- machine-specific 値

推奨の保持先:

- `~/.claude/settings.local.json`
- `~/.claude/CLAUDE.local.md`
- `~/.codex/config.local.toml`

## コマンド

- `agent-tools init`
- `agent-tools status`
- `agent-tools sync [--dry-run] [--prune]`
- `agent-tools link <name>`
- `agent-tools unlink <name>`
- `agent-tools skill <subcommand>`
- `agent-tools cleanup`

`skill` サブコマンド:

- `new`, `list`, `install`, `update`, `remove`, `installed`, `diff`, `validate`

## Breaking Changes

削除されたコマンド:

- `runpod`
- `use`, `profiles`, `current`
- `startup`, `start`, `claude`, `codex`
- `update`, `rebase`
- `build`

## config.yaml

最小例:

```yaml
config_version: 1
auto_deploy_skills: []
manage_settings: false
manage_plugins: false
manage_claude_md: false
manage_hooks: false
manage_codex_config: false
claude_mcp_servers: {}
```

有効キー:

- `config_version`
- `auto_deploy_skills`
- `manage_settings`
- `manage_plugins`
- `manage_claude_md`
- `manage_hooks`
- `manage_codex_config`
- `claude_mcp_servers`

廃止キーがある場合、`sync`/`status` はエラーにして移行を促します。

## sync の役割

`sync` は配備専用です。外部サービス作成・起動・自動更新は行いません。

同期内容:

- Claude: `settings.json`, `plugins/`, `CLAUDE.md`, `hooks/`, `skills/`, MCP 管理状態
- Codex: `config.toml`（base + local merge）, `agents/`

`--dry-run` は変更を適用しません。`--prune` は `auto_deploy_skills` にない managed skill リンクだけを削除します。

## 開発

- VCS は `jj` 前提（`git` 前提手順は非推奨）
- 実行ログは `~/.agent-tools/logs/` を参照
- 生成ログをリポジトリ配下に置かない

```bash
cargo xtask install
cargo xtask ci
cargo xtask skill-validate
cargo xtask test-all
```
