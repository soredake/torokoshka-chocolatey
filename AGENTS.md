# AGENTS.md

## Mandatory Instructions for Agents

When working on this repository, you must ALWAYS read, understand, and strictly follow all contributing guidelines and rules from the official Chocolatey Community Packages repository:
- **Contributing Guidelines**: [https://github.com/chocolatey-community/chocolatey-packages/blob/master/CONTRIBUTING.md](https://github.com/chocolatey-community/chocolatey-packages/blob/master/CONTRIBUTING.md)

Additionally, before creating, modifying, or reviewing any package, you are required to read and follow ALL official package creation documentation:
- **Package Creation Documentation**: [https://docs.chocolatey.org/en-us/create/](https://docs.chocolatey.org/en-us/create/)

**Do not guess or assume conventions. Always refer to the linked documentation above.**

## Packaging Notes

- First build of a new package: `update -Force` without a version appends today's date (`0.57` becomes `0.57.0.20261204`). Set `$global:au_Version` to the release version to keep it (`0.57` packs to `vitetris.0.57.0.nupkg`).
- In `au_SearchReplace` patterns written as PowerShell double-quoted strings, escape the regex `$` as `` `$ `` (for example ``(\`$checksum\s*=\s*)``). Otherwise PowerShell interpolates it away and the pattern silently never matches.
- `Get-RemoteFiles -Purge` renames the download to `<name>_x32.zip`, so install globs must match that name (for example `vitetris-*win*.zip`).
- Embedded installers under `automatic/*/tools/*.zip` are gitignored and downloaded at update time — never commit them.
- When testing shimmed console apps, stop the real child process, not just the shim: `choco uninstall` fails with "Access to the path ... is denied" while it is running.
- Electron-builder NSIS uninstallers only stay silent when `/S` is the FIRST argument. `'/currentuser /S'` pops the "Are you sure you want to uninstall?" dialog and hangs `choco uninstall`; build the argument list as `@('/S')` plus any mode switch.
- One-click NSIS installers that ignore `/allusers` install per-user: keep `silentArgs = '/S'`, do not pass `/allusers`, and note the per-user behaviour in the description.
- Uninstaller runs can leave an empty install folder behind — remove it in `chocolateyUninstall.ps1` after the uninstaller exits.
- A moderation note asking for a description change is only satisfied by re-pushing the SAME version ("make the required changes and resubmit the exact same version"). Repack with `choco pack <id>.nuspec --version <ver>` and push it; an AU run would publish the newest version instead and never resubmit the flagged one.
- `<description>` is generated from `README.md` by `Set-DescriptionFromReadme`, so edit `README.md` and regenerate — hand-editing only the nuspec loses the change on the next update.
- A `403 (Forbidden)` from `push.chocolatey.org` in CI while other packages in the same run push fine means the `CHOCO_API_KEY` repository secret lacks ownership of those package IDs; replace the secret rather than changing the workflow.
- `hydra-launcher` used to be intentionally unpublished (duplicate of upstream `hydralauncher`). We became maintainers of the `hydra-launcher` ID, so it is now pushable and tracked in the root README table like any other package.
