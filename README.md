# Chocolatey Packages

[![](https://github.com/soredake/torokoshka-chocolatey/actions/workflows/update-packages.yml/badge.svg)](https://github.com/soredake/torokoshka-chocolatey/actions/workflows/update-packages.yml)
[Update status](https://github.com/soredake/torokoshka-chocolatey/actions/workflows/update-packages.yml)

## Packages

The packages below fulfill requests from the [package requests repository](https://github.com/chocolatey-community/chocolatey-package-requests). Availability was checked on 2026-12-04.

| Package | Chocolatey.org | Status | Request (RFP) |
|---|---|---|---|
| achievement-watcher-fork | [Package](https://community.chocolatey.org/packages/achievement-watcher-fork) | Available | [#1664](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1664) |
| dploy | [Package](https://community.chocolatey.org/packages/dploy) | Available | [#1103](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1103) |
| freebuff | [Package](https://community.chocolatey.org/packages/freebuff) | Available | — |
| hibernate-enable-or-disable | [Package](https://community.chocolatey.org/packages/hibernate-enable-or-disable) | Available | [#1540](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1540) |
| hydra-launcher | [Package](https://community.chocolatey.org/packages/hydra-launcher) | Awaiting moderation | [#1532](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1532) |
| internetarchive | [Package](https://community.chocolatey.org/packages/internetarchive) | Available | [#1074](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1074) |
| lswitch | [Package](https://community.chocolatey.org/packages/lswitch) | Available | [#1081](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1081) |
| night-light | [Package](https://community.chocolatey.org/packages/night-light) | Available | [#1531](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1531) |
| run-hidden | [Package](https://community.chocolatey.org/packages/run-hidden) | Rejected by antiviruses | [#1529](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1529) |
| scskiller | [Package](https://community.chocolatey.org/packages/scskiller) | Available | [#1683](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1683) |
| stacher7 | [Package](https://community.chocolatey.org/packages/stacher7) | Available | [#1637](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1637) |
| syncthing-windows-setup | [Package](https://community.chocolatey.org/packages/syncthing-windows-setup) | Available | [#1415](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1415) |
| vitetris | [Package](https://community.chocolatey.org/packages/vitetris) | Available | — |
| womic | [Package](https://community.chocolatey.org/packages/womic) | Available | [#1363](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1363) |

## Chocolatey Packages Template

This contains Chocolatey packages, both manually and automatically maintained.

### Folder Structure

* automatic - where automatic packaging and packages are kept. These are packages that are automatically maintained using [chocolatey-au](https://github.com/chocolatey-community/chocolatey-au).
* av-blocked - packages rejected by antivirus scanners or blocked from the Chocolatey Community Repository; kept for reference, excluded from automatic updates.
* icons - Where you keep icon files for the packages. This is done to reduce issues when packages themselves move around.
* manual - where packages that are not automatic are kept.

### Requirements

* Chocolatey (choco.exe)

#### AU

* PowerShell v5+.
* The [chocolatey-au module](https://github.com/chocolatey-community/chocolatey-au).

### Getting started

1. Click "Use this template" then "Create a new repository". Name it `chocolatey-packages`
1. Clone the repository locally.
1. Head into the `setup` folder and perform the steps in the README there.
1. Edit this README. Update the badges at the top.

### Adapting your current source repository to this source repository template

You want to bring in all of your packages into the proper folders. We suggest using some sort of diffing tool to look at the differences between your current solution and this solution and then making adjustments to it. Pay special attention to the setup folder.

1. Bring over the following files to your package source repository:
 * `automatic\README.md`
 * `icons\README.md`
 * `manual\README.md`
 * `setup\*.*`
 * `.appveyor.yml`
1. Inspect the following file and add the differences:
 * `.gitignore`

