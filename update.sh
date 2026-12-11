#!/usr/bin/env bash
set -e

# 1. Увеличиваем патч-версию в package.json (1.0.5 -> 1.0.6)
node -e '
const fs = require("fs");
const pkg = JSON.parse(fs.readFileSync("package.json", "utf8"));
const parts = pkg.version.split(".").map(Number);
parts[2] = (parts[2] || 0) + 1;
pkg.version = parts.join(".");
fs.writeFileSync("package.json", JSON.stringify(pkg, null, 2) + "\n");
console.log("Новая версия:", pkg.version);
'

VERSION=$(node -p "require('./package.json').version")
VSIX_FILE="cspell-ru-medical-${VERSION}.vsix"

# 2. Собираем пакет .vsix
npx --yes @vscode/vsce package

# 3. Переустанавливаем в VSCodium
codium --install-extension "$PWD/$VSIX_FILE" --force
