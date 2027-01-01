# Contributing

Thanks for helping improve HyperFlight.

## Before opening an issue

- Check existing [Issues](https://github.com/ogur4ik1337/HyperFlight/issues) and [Discussions](https://github.com/ogur4ik1337/HyperFlight/discussions).
- Include your device family, HyperOS version, KernelSU or KernelSU Next version, and the exact steps needed to reproduce a bug.
- Do not post personal data, logs containing secrets, or full device identifiers.

## Pull requests

1. Keep changes focused and explain the user-visible effect.
2. Preserve the module's HyperOS-only scope and do not add device model allowlists.
3. Run `sh -n module/customize.sh module/switch.sh` and build the module ZIP.
4. Check that the ZIP contains module files at its root, not an extra `module/` directory.
5. Update the README or changelog when behavior or installation steps change.

By submitting a contribution, you agree that it may be distributed under the MIT License in this repository.
