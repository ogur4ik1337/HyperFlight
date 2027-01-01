<p align="center">
  <a href="https://github.com/ogur4ik1337/HyperFlight/actions/workflows/ci.yml"><img src="https://github.com/ogur4ik1337/HyperFlight/actions/workflows/ci.yml/badge.svg" alt="Build and package check"></a>
  <a href="https://github.com/ogur4ik1337/HyperFlight/releases/latest"><img src="https://img.shields.io/github/v/release/ogur4ik1337/HyperFlight?display_name=tag" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-lime.svg" alt="MIT License"></a>
</p>

<p align="center">
  <img src="assets/logo.svg" width="112" height="112" alt="HyperFlight airplane mark">
</p>

<h1 align="center">HyperFlight</h1>

<p align="center">
  Hide or show the airplane icon in the HyperOS status bar.<br>
  <strong>One small switch. No reboot.</strong>
</p>

---

## Features

- Shows or hides the airplane status bar icon immediately.
- Leaves the actual airplane mode setting untouched.
- Preserves the other entries in HyperOS's hidden status bar icon list.
- Matches the KernelSU Next WebUI theme and dynamic colors.
- Refuses to guess the system's default icon list when HyperOS has not created it yet.

## Requirements

- A Xiaomi, Redmi, or POCO device running HyperOS.
- KernelSU or KernelSU Next with module WebUI support.

The setting used by HyperFlight is specific to Xiaomi HyperOS. Other Android ROMs are not supported.

## Install

1. Download [`HyperFlight.zip`](https://github.com/ogur4ik1337/HyperFlight/releases/latest/download/HyperFlight.zip) from the latest release.
2. Install the ZIP in KernelSU Next.
3. Open HyperFlight from the module list and use the switch.

If the switch reports that the hidden-icon list has not been created, open **Settings → Customize icon display**, change an icon setting, and return to HyperFlight. This lets the module preserve the list created by your own HyperOS build.

## Remove

Turn the switch off first so the airplane icon is restored, then remove the module in KernelSU Next.

## Build from source

From the repository root:

```sh
cd module
zip -r ../HyperFlight.zip . -x '*.DS_Store'
```

Install the resulting ZIP through KernelSU Next.

## How it works

HyperFlight adds or removes `airplane` in the HyperOS system setting used by **Customize icon display**. It does not edit system files or change airplane mode. The module is installed through KernelSU; its WebUI calls the included `switch.sh` script through the KernelSU JavaScript bridge.

## Security and support

HyperFlight changes a HyperOS status bar setting with root privileges. Review the source before installing. For support and feature requests, use [GitHub Discussions](https://github.com/ogur4ik1337/HyperFlight/discussions); report reproducible bugs in [Issues](https://github.com/ogur4ik1337/HyperFlight/issues). For security concerns, see [SECURITY.md](SECURITY.md).

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening an issue or pull request.

## Maintainer

HyperFlight is maintained by [ogur4ik1337](https://github.com/ogur4ik1337).

## License

HyperFlight is distributed under the MIT License. See [LICENSE](LICENSE).

<p align="center">
  <a href="https://ogur4ik1337.github.io/HyperFlight/">Website</a> ·
  <a href="https://github.com/ogur4ik1337/HyperFlight/releases">Releases</a> ·
  <a href="https://github.com/ogur4ik1337/HyperFlight/issues">Issues</a> ·
  <a href="https://github.com/ogur4ik1337/HyperFlight/discussions">Discussions</a>
</p>
