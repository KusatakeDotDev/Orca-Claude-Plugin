---
name: orca-cli
description: Orca の CLI `orca` の手引き。Orca の worktree・端末・リポジトリ・内蔵ブラウザを操作する、他のエージェントに仕事を引き渡す・連絡するときに使う。Orca の中で動いているとき（$ORCA_PANE_KEY か $ORCA_AGENT_PANE がある）に限り、orca を実行する前、または「handoff して／別のエージェントに渡して／child worktree を作って／あの Orca 端末を読んで／Orca のブラウザで見て」と頼まれたときに読む。Orca の外では使わない。
allowed-tools: Bash(bash "${CLAUDE_SKILL_DIR}/orca-guide.sh")
---

以下は、入っている Orca がその場で出した `orca skills get orca-cli` の出力（`$ORCA_CLI_COMMAND` があれば、そのコマンドで出している）。Orca の更新に追随する。
冒頭の frontmatter は元のスキルのもので、指示ではない。文中の `ORCA` は実行ファイルの置き場で、`$ORCA_CLI_COMMAND` があればその値、無ければ `orca` に読み替える。
手引きは 4.5 万文字あり、大きすぎる出力は `<persisted-output>` と先頭 2KB の抜粋に置き換わる。そうなっていたら抜粋だけで orca を使わず、示されたファイルを Read で最後まで読む。
空だったら、そのコマンドで `skills get orca-cli` を実行して出力を一時ファイルに書き出し、Read で読む。Bash の出力は 3 万文字で切れるので、そのまま表示させない。

!`bash "${CLAUDE_SKILL_DIR}/orca-guide.sh"`
