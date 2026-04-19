#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${HOME}/.local/opt/obsidian"
BIN_DIR="${HOME}/.local/bin"
DESKTOP_DIR="${HOME}/.local/share/applications"
ICON_ROOT="${HOME}/.local/share/icons/hicolor"
APPIMAGE="${APP_DIR}/Obsidian.AppImage"
WRAPPER="${BIN_DIR}/obsidian"
DESKTOP_FILE="${DESKTOP_DIR}/obsidian.desktop"

mkdir -p "${APP_DIR}" "${BIN_DIR}" "${DESKTOP_DIR}" "${ICON_ROOT}"

ARCH="$(uname -m)"
case "${ARCH}" in
  x86_64|amd64)
    ASSET_SUFFIX=".AppImage"
    ;;
  aarch64|arm64)
    ASSET_SUFFIX="-arm64.AppImage"
    ;;
  *)
    echo "Unsupported architecture: ${ARCH}" >&2
    exit 1
    ;;
esac

read -r TAG URL <<EOF
$(python3 - <<'PY'
import json
import urllib.request

api = 'https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest'
with urllib.request.urlopen(api, timeout=30) as r:
    release = json.load(r)

suffix = '.AppImage' if __import__('os').uname().machine in ('x86_64', 'amd64') else '-arm64.AppImage'
url = None
for asset in release.get('assets', []):
    name = asset.get('name', '')
    if name.endswith(suffix):
        url = asset.get('browser_download_url')
        break
if not url:
    raise SystemExit('No matching AppImage asset found in latest release')
print(release.get('tag_name', ''), url)
PY
)
EOF

if [[ -z "${TAG}" || -z "${URL}" ]]; then
  echo "Failed to resolve latest Obsidian release URL" >&2
  exit 1
fi

echo "Installing Obsidian ${TAG} from ${URL}"
curl -L --fail --retry 3 --retry-delay 2 -o "${APPIMAGE}.part" "${URL}"
mv "${APPIMAGE}.part" "${APPIMAGE}"
chmod +x "${APPIMAGE}"
printf '%s\n' "${TAG}" > "${APP_DIR}/VERSION"

cat > "${WRAPPER}" <<'EOS'
#!/usr/bin/env bash
set -euo pipefail

APPIMAGE="${HOME}/.local/opt/obsidian/Obsidian.AppImage"

if [[ ! -x "${APPIMAGE}" ]]; then
  echo "Obsidian AppImage not found or not executable: ${APPIMAGE}" >&2
  exit 1
fi

ERR_FILE="$(mktemp)"
if "${APPIMAGE}" "$@" 2>"${ERR_FILE}"; then
  rm -f "${ERR_FILE}"
  exit 0
fi
STATUS=$?

if grep -Eiq 'fuse|libfuse|AppImages require FUSE' "${ERR_FILE}"; then
  rm -f "${ERR_FILE}"
  exec "${APPIMAGE}" --appimage-extract-and-run "$@"
fi

if grep -Eiq 'gpu process isn.t usable|gpu_data_manager_impl_private' "${ERR_FILE}"; then
  rm -f "${ERR_FILE}"
  exec "${APPIMAGE}" --appimage-extract-and-run --disable-gpu "$@"
fi

cat "${ERR_FILE}" >&2
rm -f "${ERR_FILE}"
exit "${STATUS}"
EOS
chmod +x "${WRAPPER}"

WORK_DIR="$(mktemp -d)"
pushd "${WORK_DIR}" >/dev/null
"${APPIMAGE}" --appimage-extract usr/share/icons/hicolor >/dev/null
for size in 16 32 48 64 128 256 512; do
  src="${WORK_DIR}/squashfs-root/usr/share/icons/hicolor/${size}x${size}/apps/obsidian.png"
  if [[ -f "${src}" ]]; then
    mkdir -p "${ICON_ROOT}/${size}x${size}/apps"
    cp -f "${src}" "${ICON_ROOT}/${size}x${size}/apps/obsidian.png"
  fi
done
popd >/dev/null
rm -rf "${WORK_DIR}"

cat > "${DESKTOP_FILE}" <<EOF
[Desktop Entry]
Name=Obsidian
Comment=Knowledge base app
Exec=${WRAPPER} %u
Icon=${ICON_ROOT}/512x512/apps/obsidian.png
Terminal=false
Type=Application
Categories=Office;Utility;TextEditor;
MimeType=x-scheme-handler/obsidian;
StartupWMClass=obsidian
EOF

xdg-mime default obsidian.desktop x-scheme-handler/obsidian || true
update-desktop-database "${DESKTOP_DIR}" || true
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -f -t "${ICON_ROOT}" || true
fi

echo "Obsidian installed: ${APPIMAGE}"
echo "Launcher: ${WRAPPER}"
