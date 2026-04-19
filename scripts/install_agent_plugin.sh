#!/usr/bin/env bash
set -euo pipefail

PLUGIN="${1:-codexdian}"
VAULT="${2:-${HOME}/LLM-Wiki-Vault}"

if [[ ! -d "${VAULT}" ]]; then
  echo "Vault not found: ${VAULT}" >&2
  exit 1
fi

case "${PLUGIN}" in
  codexdian)
    REPO="cfsheep/codexdian"
    PLUGIN_ID="codexdian"
    ;;
  claudian)
    REPO="YishenTu/claudian"
    PLUGIN_ID="claudian"
    ;;
  *)
    echo "Unsupported plugin: ${PLUGIN}. Use codexdian or claudian." >&2
    exit 1
    ;;
esac

PLUGIN_DIR="${VAULT}/.obsidian/plugins/${PLUGIN_ID}"
mkdir -p "${PLUGIN_DIR}" "${VAULT}/.obsidian"

python3 - <<PY
import json
import os
import urllib.request
from pathlib import Path

repo = ${REPO@Q}
plugin_id = ${PLUGIN_ID@Q}
plugin_dir = Path(${PLUGIN_DIR@Q})
community_plugins_path = Path(${VAULT@Q}) / '.obsidian' / 'community-plugins.json'

api = f'https://api.github.com/repos/{repo}/releases/latest'
req = urllib.request.Request(api, headers={'User-Agent': 'vault-bootstrap'})
with urllib.request.urlopen(req, timeout=30) as r:
    release = json.load(r)

assets = {a.get('name'): a.get('browser_download_url') for a in release.get('assets', [])}
required = ['main.js', 'manifest.json', 'styles.css']
missing = [x for x in required if x not in assets]
if missing:
    raise SystemExit(f'Missing required assets {missing} in {repo} latest release')

for name in required:
    with urllib.request.urlopen(assets[name], timeout=60) as r:
        data = r.read()
    (plugin_dir / name).write_bytes(data)

manifest = json.loads((plugin_dir / 'manifest.json').read_text(encoding='utf-8'))
if manifest.get('id') != plugin_id:
    raise SystemExit(f'Unexpected plugin id: {manifest.get("id")}, expected: {plugin_id}')

plugins = []
if community_plugins_path.exists():
    try:
        plugins = json.loads(community_plugins_path.read_text(encoding='utf-8'))
        if not isinstance(plugins, list):
            plugins = []
    except Exception:
        plugins = []

if plugin_id not in plugins:
    plugins.append(plugin_id)
community_plugins_path.write_text(json.dumps(plugins, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

meta = {
    'plugin': plugin_id,
    'release_tag': release.get('tag_name'),
    'repo': f'https://github.com/{repo}'
}
(plugin_dir / '.install-meta.json').write_text(json.dumps(meta, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

print(f'Installed {plugin_id} from {repo} @ {release.get("tag_name")}')
print(f'Path: {plugin_dir}')
PY

if [[ "${PLUGIN_ID}" == "codexdian" ]]; then
  if command -v codex >/dev/null 2>&1; then
    echo "codex cli found: $(command -v codex)"
  else
    echo "Warning: codex CLI not found in PATH. Install with: npm i -g @openai/codex" >&2
  fi
fi

echo "Done. Restart Obsidian and enable plugin if needed."
