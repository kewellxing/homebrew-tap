# Homebrew Tap for HIFI X Player & macOS Audio CLI Tools

Official [Homebrew](https://brew.sh/) tap for installing **HIFI X Player** and its companion MIT open-source macOS audio diagnostic CLI utilities.

## Quick Install

```bash
# Add the tap (optional — Homebrew auto-taps on direct install below)
brew tap kewellxing/tap
```

### Open-Source macOS Audio CLI Tools (Formulae)

| Tool | Description | Install Command |
| --- | --- | --- |
| **[mac-dac-probe](https://github.com/kewellxing/mac-dac-probe)** | Inspect USB DAC native sample rates, physical integer PCM streams, DoP v1.1 viability, and Core Audio Exclusive (Hog Mode) | `brew install kewellxing/tap/mac-dac-probe` |
| **[lossless-fft-check](https://github.com/kewellxing/lossless-fft-check)** | Audit FLAC/WAV/AIFF/ALAC files for lossy transcodes using 16K Blackman-Harris FFT via Apple Accelerate | `brew install kewellxing/tap/lossless-fft-check` |

### Desktop App (Cask)

| App | Description | Install Command |
| --- | --- | --- |
| **[HIFI X Player](https://github.com/kewellxing/hifi-x-player)** | Verifiable bit-perfect local Hi-Fi music player for macOS (60-min free trial, one-time purchase) | `brew install --cask kewellxing/tap/hifi-x-player` |

> **First-launch note for HIFI X Player:** Early-access builds are not yet Apple Developer ID notarized. If macOS Gatekeeper blocks first launch, open **System Settings → Privacy & Security → Open Anyway**. Every release archive is verified against its published `SHA-256` checksum.

## Upgrade

```bash
brew update
brew upgrade kewellxing/tap/mac-dac-probe kewellxing/tap/lossless-fft-check
brew upgrade --cask kewellxing/tap/hifi-x-player
```

## Requirements

- macOS 13.0 Ventura or later (Universal `arm64` + `x86_64` binaries)

## License

Tap recipes are licensed under the [MIT License](LICENSE). Individual projects carry their respective licenses (MIT for `mac-dac-probe` and `lossless-fft-check`; proprietary commercial license for `HIFI X Player`).
