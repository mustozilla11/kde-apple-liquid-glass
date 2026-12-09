# KDE Plasma 6 — Apple Liquid Glass (Clear Dark)

Sıfırdan tek komutla kurulabilen tam paket **KDE Plasma 6 Apple Liquid Glass (Clear Dark)** kurulumu (`MacTahoe-Dark` + `AppleLiquidGlassDark` + `Darkly` + `Klassy` + `Better Blur DX` + `WhiteSur-Dark` + `iglass`).

## Tek Komutla Sıfırdan Kurulum (Arch / CachyOS)
```bash
git clone https://github.com/mustozilla11/kde-apple-liquid-glass.git
cd kde-apple-liquid-glass
chmod +x install.sh
./install.sh
```

## `install.sh` Neleri Otomatik Kurar?
1. Eksik Arch/AUR paketlerini (`darkly`, `klassy`, `kwin-effects-better-blur-dx`, `jq`, `kitty`) `paru`/`yay` ile kurar.
2. Repo içindeki **MacTahoe-Dark** Plasma temasını, **WhiteSur-Dark** GTK temasını ve **WhiteSur-cursors** imlecini yerleştirir.
3. **WhiteSur-dark** ikon seti yoksa GitHub'dan otomatik indirip kurar.
4. **iglass**'ı kurup `kitty` için `Clear Dark` (`%50` cam + blur) profilini uygular.
5. **AppleLiquidGlassDark** renk şemasını, **Konsole** `iglassClearDark` temasını, **Darkly** (Finder tarzı akıcı 60+ FPS Dolphin), **Klassy** (`14px` köşe + cam çerçeve), **Better Blur DX** (refraction) ve **GTK3/4** ayarlarını tek seferde uygulayıp KWin'i yeniden yükler.
