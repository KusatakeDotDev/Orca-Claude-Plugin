# orca (Claude Code plugin)

Orca の中で起動した Claude Code にだけ、`orca` CLI の使い方を教えるプラグイン。

- **SessionStart フック**: `$ORCA_PANE_KEY`（または `$ORCA_AGENT_PANE`）があるときだけ、Orca の中にいることと手引きの在りかを短く伝える。Orca の外では何も出さない。
- **スキル `orca:orca-cli`**: 呼ばれた時点で `orca skills get orca-cli` を実行し、入っている Orca の手引きを全文読む。`$ORCA_CLI_COMMAND` があれば、`orca` の代わりにその値を実行する。Orca の更新に追随する。

## インストール

```
/plugin marketplace add KusatakeDotDev/Orca-Claude-Plugins
/plugin install orca@orca-claude-plugins
```

## Orca が入れたスキルを止める

Orca は `~/.claude/skills/orca-cli` に同じ手引きのスキルを入れる。こちらは Orca の外でも "handoff" などの言葉で選ばれるので、`~/.claude/settings.json` で止める。

```json
{
  "skillOverrides": {
    "orca-cli": "off"
  }
}
```

`SKILL.md` を書き換える方法は、`orca skills update` で上書きされるので使わない。

## スキルを確認なしで読ませる

許可モードが default のとき、Claude が `orca:orca-cli` スキルを読むたびに確認が出る。出さないようにするには、`~/.claude/settings.json` の許可ルールに足す。上の `skillOverrides` と同じファイルに書ける。

```json
{
  "permissions": {
    "allow": ["Skill(orca:orca-cli)"]
  }
}
```

スキルの中で手引きを取り出すコマンド（`orca-guide.sh`）は、スキル自身の `allowed-tools` で許可してあるので、別のルールは要らない。

## 必要なもの

- `orca` が PATH にあること。`$ORCA_CLI_COMMAND` があれば、PATH の `orca` の代わりにその値を使う
- `bash`（Windows では Git Bash）
