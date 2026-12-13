#!/usr/bin/env bash
# Claude Code の SessionStart フック。Orca が起動した端末のときだけ、Orca の中にいることと手引きの在りかを context に入れる。
# 目印は Orca 自身のフック（~/.orca/agent-hooks/claude-hook-impl.cmd）と同じ ORCA_PANE_KEY / ORCA_AGENT_PANE。
# 手引きの本文はここでは出さない。orca skills get orca-cli は 4.5 万文字あり、フックの出力は 10,000 文字を超えると
# context に入らずファイルに逃がされるため。本文はこのプラグインの orca-cli スキルが、呼ばれたときに CLI から取り出す。
[ -n "${ORCA_PANE_KEY:-${ORCA_AGENT_PANE:-}}" ] || exit 0

# Orca は WSL などで CLI の実体を ORCA_CLI_COMMAND に入れる。無ければ orca。
orca_cmd="${ORCA_CLI_COMMAND:-orca}"

cat <<EOF
# Orca の中で動いている

この Claude Code は Orca が起動した端末で動いている。
- worktree・端末・リポジトリ・Orca の内蔵ブラウザを操作する、他のエージェントに仕事を引き渡す・連絡するのは \`$orca_cmd\` CLI。実行する前に Skill ツールで \`orca:orca-cli\` スキルを読む。
- スキルが使えないときは \`$orca_cmd skills get orca-cli\` の出力を一時ファイルに書き出し、Read で読む。4.5 万文字あり、そのまま表示させると途中で切れる。
- 手引きに出てくる \`ORCA\` は実行ファイルの置き場で、この端末では \`$orca_cmd\` に読み替える。
EOF
exit 0
