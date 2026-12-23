#!/usr/bin/env bash
# Copia os guias da fonte (o repositório do produto) e gera o ZIP da OpenAI.
# Uso: ./build.sh [caminho/para/app-modules/konra-mcp/resources/skills]
set -euo pipefail
cd "$(dirname "$0")"
if [ -n "${1:-}" ]; then rm -rf konra/skills; cp -r "$1" konra/skills; fi
rm -rf dist; mkdir -p dist/openai
cp -r konra/skills openai/assets konra/README.md konra/LICENSE openai/.codex-plugin openai/.mcp.json dist/openai/
(cd dist/openai && python3 -c "import shutil; shutil.make_archive('../konra-openai', 'zip', '.')")
echo "dist/konra-openai.zip"
