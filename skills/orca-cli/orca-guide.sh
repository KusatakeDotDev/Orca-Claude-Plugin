#!/usr/bin/env bash
# orca-cli スキルの `!` 行から呼ばれ、入っている Orca の手引き（orca skills get orca-cli）を出す。
# Orca は WSL などで CLI の実体を ORCA_CLI_COMMAND に入れる。無ければ orca。その値が動かなくても orca に切り替えない。
# 別の Orca を操作しかねないとして、Orca 自身の手引きが禁じている。
# この展開を `!` 行に直接書くと、Claude Code は実行前に確かめられないコマンドとして扱い、
# default モードではスキルの呼び出しごと中止する。だから展開はこのスクリプトの中で行う。
exec "${ORCA_CLI_COMMAND:-orca}" skills get orca-cli
