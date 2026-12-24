# Made by Ghost, for Homebrew

Free little apps from [Made by Ghost](https://madebyghost.github.io/), installed from the terminal.

```bash
brew install --cask madebyghost/tap/cleaner
brew install --cask madebyghost/tap/switchssh
```

| App | What it does | Needs |
|---|---|---|
| [Cleaner](https://github.com/mehedee/Cleaner) | Shows your disk as a map and clears files your apps can make again | macOS 14 or later |
| [SwitchSSH](https://github.com/mehedee/SwitchSSH) | Switches SSH keys and Git identities per repository | macOS 13 or later, Apple silicon |

Both apps are signed by WorkersLab LLC and notarized by Apple.

## Updating a cask

After a new release, run `brew bump-cask-pr --write-only --version <version> madebyghost/tap/<app>`, check the change, then commit and push it.
