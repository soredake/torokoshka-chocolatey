# Chocolatey Packages

~~~
<!-- EDIT ME-->

[![](https://ci.appveyor.com/api/projects/status/github/YOUR_GITHUB_USERNAME_HERE/chocolatey-packages?svg=true)](https://ci.appveyor.com/project/YOUR_GITHUB_USERNAME_HERE/chocolatey-packages)
[Update status](https://gist.github.com/YOUR_GITHUB_USERNAME_HERE/YOUR_GIST_ID)

<!-- REMOVE THE squiggles "~" surrounding this (this should not be a code block) -->
~~~

## Packages

All packages below were pushed to the Chocolatey Community Repository and are currently awaiting moderation (2026-11-28). Each fulfills a package request from the [package requests repository](https://github.com/chocolatey-community/chocolatey-package-requests).

| Package | Chocolatey.org | Request (RFP) |
|---|---|---|
| dploy | https://community.chocolatey.org/packages/dploy | [#1103](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1103) |
| womic | https://community.chocolatey.org/packages/womic | [#1363](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1363) |
| night-light | https://community.chocolatey.org/packages/night-light | [#1531](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1531) |
| internetarchive | https://community.chocolatey.org/packages/internetarchive | [#1074](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1074) |
| lswitch | https://community.chocolatey.org/packages/lswitch | [#1081](https://github.com/chocolatey-community/chocolatey-package-requests/issues/1081) |

## Chocolatey Packages Template

This contains Chocolatey packages, both manually and automatically maintained.

### Folder Structure

* automatic - where automatic packaging and packages are kept. These are packages that are automatically maintained using [chocolatey-au](https://github.com/chocolatey-community/chocolatey-au).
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

