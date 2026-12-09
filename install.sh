#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> [1/6] Checking Arch/CachyOS AUR packages (darkly, klassy, kwin-effects-better-blur-dx, jq, kitty)..."
AUR_HELPER=""
if command -v paru >/dev/null 2>&1; then
    AUR_HELPER="paru"
elif command -v yay >/dev/null 2>&1; then
    AUR_HELPER="yay"
fi

if [ -n "$AUR_HELPER" ]; then
    MISSING_PKGS=()
    for pkg in darkly klassy kwin-effects-better-blur-dx jq kitty; do
        if ! pacman -Qi "$pkg" >/dev/null 2>&1; then
            MISSING_PKGS+=("$pkg")
        fi
    done
    if [ "${#MISSING_PKGS[@]}" -gt 0 ]; then
        echo "    Installing missing packages: ${MISSING_PKGS[*]}"
        "$AUR_HELPER" -S --needed --noconfirm "${MISSING_PKGS[@]}"
    else
        echo "    All required packages are already installed."
    fi
else
    echo "    Warning: Neither paru nor yay found. Make sure darkly, klassy, kwin-effects-better-blur-dx, jq, and kitty are installed."
fi

echo "==> [2/6] Installing bundled Plasma theme, GTK theme, cursors, color schemes, and configs..."
mkdir -p ~/.local/share/plasma/desktoptheme ~/.themes ~/.icons ~/.local/share/color-schemes ~/.local/share/konsole ~/.config/klassy ~/.config/kitty ~/.config/gtk-3.0 ~/.config/gtk-4.0

cp -a "$SCRIPT_DIR/plasma/desktoptheme/MacTahoe-Dark" ~/.local/share/plasma/desktoptheme/
cp -a "$SCRIPT_DIR/themes/WhiteSur-Dark" ~/.themes/
cp -a "$SCRIPT_DIR/cursors/WhiteSur-cursors" ~/.icons/
cp "$SCRIPT_DIR/color-schemes/AppleLiquidGlassDark.colors" ~/.local/share/color-schemes/
cp "$SCRIPT_DIR/konsole/iglassClearDark.colorscheme" ~/.local/share/konsole/
cp "$SCRIPT_DIR/config/darklyrc" ~/.config/darklyrc
cp "$SCRIPT_DIR/config/klassyrc" ~/.config/klassy/klassyrc
cp "$SCRIPT_DIR/config/kwinrulesrc" ~/.config/kwinrulesrc

echo "==> [3/6] Checking WhiteSur-dark icon theme..."
if [ ! -d ~/.local/share/icons/WhiteSur-dark ] && [ ! -d /usr/share/icons/WhiteSur-dark ]; then
    echo "    Downloading and installing WhiteSur-icon-theme..."
    TMP_ICONS="$(mktemp -d)"
    git clone --depth=1 https://github.com/vinceliuice/WhiteSur-icon-theme.git "$TMP_ICONS"
    "$TMP_ICONS/install.sh" -t default
    rm -rf "$TMP_ICONS"
else
    echo "    WhiteSur-dark icons already installed."
fi

echo "==> [4/6] Installing iglass (Clear Dark) for kitty..."
if command -v kitty >/dev/null 2>&1; then
    if [ ! -x ~/.local/bin/iglass ] && ! command -v iglass >/dev/null 2>&1; then
        TMP_IGLASS="$(mktemp -d)"
        git clone --depth=1 https://github.com/vukkt/iglass.git "$TMP_IGLASS"
        (cd "$TMP_IGLASS" && ./install.sh --local)
        rm -rf "$TMP_IGLASS"
    fi
    IGLASS_BIN="$(command -v iglass || echo "$HOME/.local/bin/iglass")"
    if [ -x "$IGLASS_BIN" ]; then
        "$IGLASS_BIN" install --terminal kitty --variant clear --appearance dark || true
    else
        cp "$SCRIPT_DIR/kitty/iglass.conf" ~/.config/kitty/iglass.conf
    fi
fi

echo "==> [5/6] Applying Plasma, Darkly, Klassy, Better Blur DX, and GTK settings..."
plasma-apply-colorscheme AppleLiquidGlassDark || true
plasma-apply-desktoptheme MacTahoe-Dark || true
plasma-apply-cursortheme WhiteSur-cursors 2>/dev/null || true

kwriteconfig6 --file kdeglobals --group KDE --key widgetStyle Darkly
kwriteconfig6 --file kdeglobals --group KDE --key AnimationDurationFactor 0.6
kwriteconfig6 --file kdeglobals --group KDE --key frameContrast 0.32
kwriteconfig6 --file kdeglobals --group Icons --key Theme WhiteSur-dark

kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.klassy
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme Klassy
kwriteconfig6 --file kwinrc --group Plugins --key blurEnabled false
kwriteconfig6 --file kwinrc --group Plugins --key better_blur_dxEnabled true
kwriteconfig6 --file kwinrc --group Plugins --key diminactiveEnabled false
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key BlurStrength 11
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key NoiseStrength 1
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key CornerRadius 14
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key ForceContrastParams true
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key Brightness 114
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key Saturation 135
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key Contrast 104
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key RefractionStrength 15
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key RefractionEdgeSize 16
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key RefractionCornerRadius 14
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key RefractionRGBFringing 5
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key BlurDecorations true
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key BlurDocks true
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key BlurMenus true
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key BlurMatching false
kwriteconfig6 --file kwinrc --group Effect-better-blur-dx --key BlurNonMatching true
kwriteconfig6 --file kwinrc --group Effect-magiclamp --key AnimationDuration 180

for f in ~/.config/gtk-3.0/settings.ini ~/.config/gtk-4.0/settings.ini; do
    if [ ! -f "$f" ]; then
        printf '[Settings]\ngtk-application-prefer-dark-theme=true\ngtk-theme-name=WhiteSur-Dark\ngtk-icon-theme-name=WhiteSur-dark\ngtk-cursor-theme-name=WhiteSur-cursors\n' > "$f"
    else
        grep -q '^gtk-theme-name=' "$f" && sed -i 's/^gtk-theme-name=.*/gtk-theme-name=WhiteSur-Dark/' "$f" || echo 'gtk-theme-name=WhiteSur-Dark' >> "$f"
        grep -q '^gtk-icon-theme-name=' "$f" && sed -i 's/^gtk-icon-theme-name=.*/gtk-icon-theme-name=WhiteSur-dark/' "$f" || echo 'gtk-icon-theme-name=WhiteSur-dark' >> "$f"
        grep -q '^gtk-cursor-theme-name=' "$f" && sed -i 's/^gtk-cursor-theme-name=.*/gtk-cursor-theme-name=WhiteSur-cursors/' "$f" || echo 'gtk-cursor-theme-name=WhiteSur-cursors' >> "$f"
    fi
done

echo "==> [6/6] Reloading KWin & KDE services..."
qdbus6 org.kde.KWin /KWin reconfigure 2>/dev/null || true
qdbus6 org.kde.KGlobalSettings /KGlobalSettings notifyChange 2 0 2>/dev/null || true
qdbus6 org.kde.KGlobalSettings /KGlobalSettings notifyChange 4 0 2>/dev/null || true

echo ""
echo "✓ Apple Liquid Glass (Clear Dark) kurulumu tamamlandı!"
echo "  Açık olan Dolphin, Sistem Ayarları ve kitty pencerelerini kapatıp açın."
