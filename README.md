# jirathip-dev Homebrew Tap

Official Homebrew tap for `jirathip-dev` macOS desktop apps (GPUI) and CLIs.

## Usage

```sh
brew tap jirathip-dev/tap
```

### Desktop Apps (Casks — signed & notarized macOS `.dmg`)
```sh
brew install --cask jirathip-dev/tap/anvil
brew install --cask jirathip-dev/tap/drover
brew install --cask jirathip-dev/tap/cooee
brew install --cask jirathip-dev/tap/beacon
```

### Updating
```sh
brew upgrade --cask
```

## How Releases Update This Tap

Each repo's GitHub Actions `release.yml` builds, Developer-ID signs, and Apple-notarizes its `.dmg` + `.app.tar.gz`, uploads them to GitHub Releases with `SHA256SUMS`, and updates the corresponding `Casks/<app>.rb` file in this repository automatically.
