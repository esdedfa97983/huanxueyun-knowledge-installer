#!/usr/bin/env bash
set -euo pipefail

[[ $# -eq 1 ]] || { echo "用法: $0 <静态文件目录>" >&2; exit 64; }
TARGET=$1
[[ "$TARGET" = /* && "$TARGET" != / && "$TARGET" != /www && "$TARGET" != /www/wwwroot ]] || { echo "目标目录不安全" >&2; exit 1; }
[[ ! -e "$TARGET" || -z "$(find "$TARGET" -mindepth 1 -maxdepth 1 -print -quit 2>/dev/null)" ]] || { echo "目标目录非空，拒绝覆盖" >&2; exit 1; }
mkdir -p "$TARGET"
cp -a "$(dirname "$0")/frontend/admin" "$TARGET/"
cp -a "$(dirname "$0")/frontend/h5" "$TARGET/"
cp -a "$(dirname "$0")/frontend/h5-11" "$TARGET/"
echo "前端静态文件已安装到 $TARGET"
echo "完整运行需要幻血云私有后端发行包和许可证。"
