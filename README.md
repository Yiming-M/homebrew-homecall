# homebrew-homecall

This is the Homebrew tap for [HomeCall](https://github.com/Yiming-M/homecall): private family video
calls and intercom over Tailscale, hosted on a Mac at home.

```bash
brew install --cask yiming-m/homecall/homecall-host
```

This installs **HomeCall Host**, the free Mac app that runs the HomeCall server. Open it from
Applications to start the server and pair your devices. HomeCall requires
[Tailscale](https://tailscale.com/download) on the host Mac and on every device that calls it.

Update with `brew upgrade --cask homecall-host`, and remove with `brew uninstall --cask homecall-host`
(add `--zap` to delete its settings and paired devices as well).

---

## For the maintainer

This directory is the skeleton of the future **`Yiming-M/homebrew-homecall`** repository (Homebrew looks
up a tap `yiming-m/homecall` in a repository named `homebrew-homecall`). It stays in the main repository
until that repository is created; copy its contents to the root of the new repository.

### Before the first release

1. Check the cask against the built host app: the dmg filename in `url`, the app name in `app`, its
   bundle ID in `uninstall quit:` and `zap`, the minimum macOS version in `depends_on` and the folders
   it writes for `zap`.
2. Publish the notarised dmg as a GitHub release asset on `Yiming-M/homecall` (tag `v<version>`, asset
   `HomeCall-Host-<version>.dmg`).

### Releasing a new version

```bash
shasum -a 256 HomeCall-Host-<version>.dmg
```

Set `version` and `sha256` in `Casks/homecall-host.rb`, then verify it locally:

```bash
brew style Casks/homecall-host.rb
brew tap yiming-m/homecall "$(pwd)"          # a local clone of this repository
brew audit --cask --online yiming-m/homecall/homecall-host
brew install --cask yiming-m/homecall/homecall-host && brew uninstall --cask yiming-m/homecall/homecall-host
```

`.github/workflows/tests.yml` runs `brew test-bot --only-tap-syntax` on every push to `main` and on every pull request.

### The official Homebrew cask repository (homebrew/cask)

The app is not eligible yet. Homebrew's [Package Acceptance Policy](https://docs.brew.sh/Package-Acceptance-Policy)
(checked 2026-12-09) requires a GitHub project to have at least 30 forks, 30 watchers or 75 stars,
and **three times that (90 forks, 90 watchers or 225 stars) when the repository owner submits it
themselves**. A repository less than 30 days old is normally ineligible. The
[Acceptable Casks](https://docs.brew.sh/Acceptable-Casks) rules also require the app to pass
Homebrew's Gatekeeper checks (a signed, notarised app does) and to come from the developer.

Publish through this tap first. Once the public repository is more than 30 days old and has 225 stars
(or someone else submits it at 75 stars), submit `homecall-host` to homebrew/cask; users can then run
`brew install --cask homecall-host` with no tap.
