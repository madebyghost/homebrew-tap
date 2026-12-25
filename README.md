# Made by Ghost, for Homebrew

Free little apps from [Made by Ghost](https://madebyghost.github.io/), installed from the terminal.

```bash
brew install --cask madebyghost/tap/cleaner
brew install --cask madebyghost/tap/switchssh
brew install --cask madebyghost/tap/tvscope
```

| App | What it does | Needs |
|---|---|---|
| [Cleaner](https://github.com/mehedee/Cleaner) | Shows your disk as a map and clears files your apps can make again | macOS 14 or later |
| [SwitchSSH](https://github.com/mehedee/SwitchSSH) | Switches SSH keys and Git identities per repository | macOS 13 or later, Apple silicon |
| [TVScope](https://github.com/mehedee/TVScope) | Debugs, monitors and controls Android TVs over ADB | macOS 14 or later, Apple silicon |

Every app is signed by WorkersLab LLC and notarized by Apple.

## Updating a cask

GitHub Actions checks every six hours and points each cask at its app's latest release. To do it right after a release, run the **Update casks** workflow, or run `python3 update.py` and push.
