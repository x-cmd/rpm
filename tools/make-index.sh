#!/bin/sh
# 生成 rpm 索引：repodata/
#
# 注意：createrepo 必须在**仓根**跑（rpm 文件在 Packages/ 下），
# 元数据才落在 repodata/；在 Packages/ 里跑会生成 Packages/.repodata。
set -e
cd "$(dirname "$0")/.."

ROOT="${1:-.}"
ROOT="$(cd "$ROOT" && pwd)"
if command -v createrepo_c >/dev/null 2>&1; then
    (cd "$ROOT" && createrepo_c --database .)
elif command -v createrepo >/dev/null 2>&1; then
    (cd "$ROOT" && createrepo .)
else
    echo "需要 createrepo-c（apt-get install createrepo-c）" >&2
    exit 1
fi

echo "  repodata/repomd.xml"
