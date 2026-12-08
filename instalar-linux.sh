#!/usr/bin/env bash
# Instala o Editor de Glebas como app (menu de aplicativos), sem precisar de terminal.
# Uso: curl -fsSL https://raw.githubusercontent.com/ViniciusDavantelKlaus/editor-glebas-instalador/main/instalar-linux.sh | bash
set -euo pipefail
RAW="https://raw.githubusercontent.com/ViniciusDavantelKlaus/editor-glebas-instalador/main"
V=$(curl -fsSL "$RAW/latest.json" | grep -o '"version": *"[^"]*"' | grep -o '[0-9][^"]*')
DIR="$HOME/.local/share/editor-glebas"
mkdir -p "$DIR" "$HOME/.local/share/applications" "$HOME/.local/share/icons/hicolor/256x256/apps"
echo "Baixando o Editor de Glebas $V…"
curl -fL --progress-bar -o "$DIR/Editor-de-Glebas.AppImage.novo" "https://github.com/ViniciusDavantelKlaus/editor-glebas-instalador/raw/main/arquivos/Editor-de-Glebas_${V}_Linux.AppImage"
mv "$DIR/Editor-de-Glebas.AppImage.novo" "$DIR/Editor-de-Glebas.AppImage"
chmod +x "$DIR/Editor-de-Glebas.AppImage"
curl -fsSL -o "$HOME/.local/share/icons/hicolor/256x256/apps/editor-glebas.png" "$RAW/arquivos/icone.png"
cat > "$HOME/.local/share/applications/editor-glebas.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Editor de Glebas
Comment=Desenho de glebas a partir do CAR
Exec=env WEBKIT_DISABLE_DMABUF_RENDERER=1 $DIR/Editor-de-Glebas.AppImage
Icon=editor-glebas
Terminal=false
Categories=Utility;Office;
StartupWMClass=editor-glebas
DESK
update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true
echo "Pronto. Procure \"Editor de Glebas\" no menu de aplicativos. As próximas versões se instalam sozinhas."
