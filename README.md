# KDE Plasma 6 — Apple Liquid Glass (Clear Dark)

KDE Plasma 6 için **macOS 26 Tahoe / Apple Liquid Glass (Clear Dark)** masaüstü kurulumu. `iglass` Clear Dark paleti, `Better Blur DX` ışık kırılması (refraction), `Darkly`, `Klassy` ve `MacTahoe-Dark` ile tüm sistemde uyumlu, akıcı cam görünümü.

## İçindekiler
- `color-schemes/AppleLiquidGlassDark.colors` — `iglass Clear Dark` Apple sistem renk şeması
- `konsole/iglassClearDark.colorscheme` — Konsole için `%55` şeffaf + blur Clear Dark teması
- `kitty/iglass.conf` — kitty için `iglass Clear Dark` (`%50` şeffaf + `12` blur)
- `config/darklyrc` — 14px Tahoe köşeleri, Finder tarzı şeffaf kenar çubuğu/menüler ve akıcı kaydırma için opak Dolphin dosya alanı
- `config/klassyrc` — 14px yuvarlatılmış başlık çubuğu, şeffaflık ve ince cam kenar parıltısı
- `config/kwinrulesrc` — Sistem uygulamaları için `%82` aktif / `%76` pasif Liquid Glass kuralı (Dolphin 60+ FPS için hariç)
- `install.sh` — Tek komutla tüm ayarları ve `Better Blur DX` refraction parametrelerini uygular

## Gereksinimler (Arch / CachyOS)
```bash
paru -S darkly klassy kwin-effects-better-blur-dx
```
Ek olarak Plasma teması `MacTahoe-Dark`, GTK teması `WhiteSur-Dark`, simgeler `WhiteSur-dark` ve imleç `WhiteSur-cursors` kurulu olmalıdır.

## Kurulum
```bash
chmod +x install.sh
./install.sh
```
