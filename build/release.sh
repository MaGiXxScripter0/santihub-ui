#!/usr/bin/env bash
# Все файлы для публикации в dist/: santi.lua, santi.min.lua, santi-demo.lua, windui.lua, loader.lua
# и version.json (версия, канал, коммит, размеры, sha256). Каждый .lua проверяется luau-compile.
#   bash build/release.sh                  → канал local (проверить локально)
#   CHANNEL=dev bash build/release.sh      → так CI собирает ветку dist (каждый пуш в main)
#   CHANNEL=stable bash build/release.sh   → так CI собирает релиз по тегу v*
# Нужны darklua, node; luau-compile — для проверки (в CI обязателен).
set -euo pipefail
cd "$(dirname "$0")/.."

CHANNEL=${CHANNEL:-local}
REPO_URL="https://github.com/MaGiXxScripter0/santihub-ui"
VERSION=$(sed -nE 's/^SantiUI\.Version = "([^"]+)".*/\1/p' santi/Init.lua)
[ -n "$VERSION" ] || { echo "✗ не нашёл SantiUI.Version в santi/Init.lua"; exit 1; }
WINDUI_VERSION=$(node -p "require('./package.json').version")
COMMIT=${GITHUB_SHA:-$(git rev-parse HEAD 2>/dev/null || echo unknown)}
SHORT=${COMMIT:0:7}
DATE=$(date -u '+%Y-%m-%dT%H:%M:%SZ')

FILES=(santi.lua santi.min.lua santi-demo.lua windui.lua loader.lua version.json)
mkdir -p dist
for f in "${FILES[@]}"; do rm -f "dist/$f"; done
TMP=$(mktemp)
trap 'rm -f "$TMP"' EXIT

header() {
	cat <<EOF
--[[
	SantiUI v$VERSION · $CHANNEL · $SHORT · ${DATE%%T*}
	$REPO_URL — исходники в santi/, лицензия MIT
]]
EOF
}

# $1 — вход, $2 — файл в dist/, $3 — конфиг darklua
santi() {
	darklua process "$1" "$TMP" --config "$3" >/dev/null
	{ header; cat "$TMP"; } > "dist/$2"
}

santi santi/Init.lua santi.lua build/darklua.dev.config.json
santi santi/Init.lua santi.min.lua build/darklua.config.json
santi santi-demo.lua santi-demo.lua build/darklua.dev.config.json

# форк WindUI собирается своим build.sh в dist/main.lua
bash build/build.sh build >/dev/null
mv dist/main.lua dist/windui.lua

cp loader.lua dist/loader.lua

if command -v luau-compile >/dev/null 2>&1; then
	for f in "${FILES[@]}"; do
		[ "${f##*.}" = lua ] || continue
		luau-compile --binary "dist/$f" >/dev/null || { echo "✗ dist/$f не компилируется"; exit 1; }
	done
elif [ -n "${CI:-}" ]; then
	echo "✗ в CI нужен luau-compile"; exit 1
else
	echo "! luau-compile не найден — проверка компиляции пропущена"
fi

VERSION="$VERSION" WINDUI_VERSION="$WINDUI_VERSION" CHANNEL="$CHANNEL" COMMIT="$COMMIT" DATE="$DATE" node -e '
const fs = require("fs"), crypto = require("crypto");
const files = {};
for (const name of ["santi.lua", "santi.min.lua", "santi-demo.lua", "windui.lua", "loader.lua"]) {
	const data = fs.readFileSync("dist/" + name);
	files[name] = { size: data.length, sha256: crypto.createHash("sha256").update(data).digest("hex") };
}
const e = process.env;
const manifest = { name: "SantiUI", version: e.VERSION, windui: e.WINDUI_VERSION, channel: e.CHANNEL, commit: e.COMMIT, date: e.DATE, files };
fs.writeFileSync("dist/version.json", JSON.stringify(manifest, null, "\t") + "\n");
'

echo "✓ SantiUI v$VERSION ($CHANNEL, $SHORT) → dist/"
for f in "${FILES[@]}"; do
	printf '  %-16s %5d KB\n' "$f" $(( $(wc -c < "dist/$f") / 1024 ))
done
