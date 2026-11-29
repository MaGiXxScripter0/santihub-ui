#!/usr/bin/env bash
# Сборка SantiUI в один файл.
#   bash build/santi.sh          → dist/santi.lua       (библиотека, возвращает таблицу UI)
#   bash build/santi.sh demo     → dist/santi-demo.lua  (демо со всеми элементами)
#   bash build/santi.sh release  → dist/santi.min.lua   (без комментариев и типов, имена сокращены)
set -euo pipefail
cd "$(dirname "$0")/.."

MODE=${1:-lib}
mkdir -p dist

case "$MODE" in
	lib) INPUT="santi/Init.lua"; OUTPUT="dist/santi.lua"; CONFIG="build/darklua.dev.config.json" ;;
	demo) INPUT="santi-demo.lua"; OUTPUT="dist/santi-demo.lua"; CONFIG="build/darklua.dev.config.json" ;;
	release) INPUT="santi/Init.lua"; OUTPUT="dist/santi.min.lua"; CONFIG="build/darklua.config.json" ;;
	*) echo "неизвестный режим: $MODE (lib | demo | release)"; exit 1 ;;
esac

darklua process "$INPUT" "$OUTPUT" --config "$CONFIG"
SIZE=$(($(wc -c < "$OUTPUT") / 1024))
echo "✓ $OUTPUT (${SIZE} KB)"
