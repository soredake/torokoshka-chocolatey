# Syncthing Windows Setup

A lightweight yet full-featured Windows installer for the open-source [Syncthing](https://syncthing.net/) file-synchronization application by Bill Stewart.

This package installs in all-users mode (`/allusers /silent`): Syncthing runs as a Windows service with automatic startup, a firewall rule is created, and Syncthing binaries are downloaded from the official GitHub releases by the installer itself. Uninstalling stops and removes the service, the firewall rule and the files.

This is a different installation model from the standalone [`syncthing`](https://community.chocolatey.org/packages/syncthing) package (plain binaries, no service).

Fulfills [chocolatey-community/chocolatey-package-requests#1415](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1415).
