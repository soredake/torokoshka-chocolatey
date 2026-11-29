# Achievement Watcher (fork)

Achievement file parser with real-time notification, automatic screenshot and playtime tracking. Works with Steam, Steam emulators and DLL-based achievement solutions.

This package tracks the **actively maintained fork** by [darktakayanagi](https://github.com/darktakayanagi/Achievement-Watcher) (2.x). The original project ([xan105/Achievement-Watcher](https://github.com/xan105/Achievement-Watcher)) is archived since 2024 and its last release was 1.6.8 — that one is covered by the existing [`achievement-watcher`](https://community.chocolatey.org/packages/achievement-watcher) package, hence the `-fork` suffix on this id.

The package installs the official setup version (electron-builder NSIS installer, per-user, silent flag `/S`). Note on uninstall: the fork's uninstaller currently exits without doing anything when run silently, so the package uninstalls through the vendor uninstaller first and falls back to removing the per-user app files, registry entry and shortcuts when needed.

Fulfills [chocolatey-community/chocolatey-package-requests#1664](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1664).
