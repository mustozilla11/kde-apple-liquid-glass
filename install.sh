#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing Apple Liquid Glass (Clear Dark) color schemes and configs..."
mkdir -p ~/.local/share/color-schemes ~/.local/share/konsole ~/.config/klassy ~/.config/kitty
cp "$SCRIPT_DIR/color-schemes/AppleLiquidGlassDark.colors" ~/.local/share/color-schemes/
cp "$SCRIPT_DIR/konsole/iglassClearDark.colorscheme" ~/.local/share/konsole/
cp "$SCRIPT_DIR/config/darklyrc" ~/.config/darklyrc
cp "$SCRIPT_DIR/config/klassyrc" ~/.config/klassy/klassyrc
cp "$SCRIPT_DIR/config/kwinrulesrc" ~/.config/kwinrulesrc
cp "$SCRIPT_DIR/kitty/iglass.conf" ~/.config/kitty/iglass.conf

echo "==> Applying Plasma color scheme, desktop theme, and cursor..."
plasma-apply-colorscheme AppleLiquidGlassDark || true
plasma-apply-desktoptheme MacTahoe-Dark || true
plasma-apply-cursortheme WhiteSur-cursors 2>/dev/null || true

echo "==> Configuring KDE style, icons, and animation speed..."
kwriteconfig6 --file kdeglobals --group KDE --key widgetStyle Darkly
kwriteconfig6 --file kdeglobals --group KDE --key AnimationDurationFactor 0.6
kwriteconfig6 --file kdeglobals --group KDE --key frameContrast 0.32
kwriteconfig6 --file kdeglobals --group Icons --key Theme WhiteSur-dark

echo "==> Configuring Klassy decoration and Better Blur DX (Liquid Glass)..."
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

echo "==> Syncing GTK3/GTK4 theme and icons..."
for f in ~/.config/gtk-3.0/settings.ini ~/.config/gtk-4.0/settings.ini; do
    if [ -f "$f" ]; then
        sed -i 's/^gtk-theme-name=.*/gtk-theme-name=WhiteSur-Dark/' "$f"
        sed -i 's/^gtk-icon-theme-name=.*/gtk-icon-theme-name=WhiteSur-dark/' "$f"
    fi
done

echo "==> Reloading KWin..."
qdbus6 org.kde.KWin /KWin reconfigure 2>/dev/null || true
qdbus6 org.kde.KGlobalSettings /KGlobalSettings notifyChange 2 0 2>/dev/null || true
qdbus6 org.kde.KGlobalSettings /KGlobalSettings notifyChange 4 0 2>/dev/null || true

echo "Done! Reopen KDE apps (Dolphin, System Settings, kitty) to see all changes."
