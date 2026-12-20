#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
PET="${1:-}"

case "$PET" in
  ran-watercolor) PET_ID=ran-watercolor ;;
  ran-mouri-chibi) PET_ID=ran-chibi-clear-v2 ;;
  porco-rosso-chibi) PET_ID=porco-rosso-chibi-v1 ;;
  mitsuha-miyamizu-chibi) PET_ID=mitsuha-miyamizu-chibi ;;
  *)
    printf '用法: bash install.sh <ran-watercolor|ran-mouri-chibi|porco-rosso-chibi|mitsuha-miyamizu-chibi>\n' >&2
    exit 2
    ;;
esac

SOURCE="$ROOT/pets/$PET"
DEST="${CODEX_HOME:-$HOME/.codex}/pets/$PET_ID"
for file in pet.json spritesheet.webp; do
  if [[ ! -f "$SOURCE/$file" || ! -s "$SOURCE/$file" ]]; then
    echo "安装包缺少有效的 $file 文件" >&2
    exit 1
  fi
done

mkdir -p "$DEST"
install -m 0644 "$SOURCE/pet.json" "$SOURCE/spritesheet.webp" "$DEST/"
echo "已安装到 $DEST"
echo "请完全退出并重新启动 Codex Desktop。"
