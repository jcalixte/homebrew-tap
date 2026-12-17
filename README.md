# homebrew-tap

Personal Homebrew tap.

## Get the Apoena Store

The Apoena Store lists everything in this tap, explains each app before you install it, and
shows what changed in every version you skip before you update.

```sh
brew install --cask jcalixte/tap/apoena-store
```

Without Homebrew, download `ApoenaStore-<version>.zip` from the
[latest release](https://github.com/jcalixte/apoena-store/releases/latest), unzip it and move
`Apoena Store.app` to Applications. It is notarized, so it opens without a warning, and it
shows how to install Homebrew, which it uses for everything else.

## What it ships

- **[Apoena Store](https://github.com/jcalixte/apoena-store)** (cask) — a catalog of this
  tap, with release notes for every version between yours and the latest.
- **[Cran](https://github.com/jcalixte/cran)** (cask) — keyboard-driven screenshots,
  compressed before they are handed over.
- **[tinyimg](https://github.com/jcalixte/tinyimg)** — losslessly optimize PNG
  and JPG images with a minimal terminal UI.
- **[printboard](https://github.com/jcalixte/board-setup)** — print the Enabler
  project board's papers at the right size, count, and version. Needs
  `printboard setup --deck "<url>"` once, because the deck is org-restricted.
- **[starkit](https://github.com/jcalixte/starkit)** (cask) — keyboard-summoned
  launcher for personal automations, written in Gleam. Notarized, so it opens
  without the right-click-open dance. Needs `bun` on your `PATH`;
  `brew info --cask starkit` says why it is not a dependency.
- **[Pororoca](https://github.com/jcalixte/pororoca-mac)** (cask) — podcast player that also
  reads articles. Needs only your atproto handle: it reads your Subscriptions from your PDS.
- **[Fail Well](https://github.com/jcalixte/failwell-mac)** (cask) — menu bar timer that
  compares planned steps and estimates with what actually ran. Opens with ⌃⌥⌘F; no
  permission to grant.

## Install

```sh
brew install jcalixte/tap/tinyimg
```

That command auto-taps `jcalixte/homebrew-tap` and installs the formula.

## What gets installed

- `tinyimg` binary in your Homebrew prefix (`/opt/homebrew/bin` on Apple Silicon,
  `/usr/local/bin` on Intel)
- Runtime dependencies: `erlang`, `oxipng`, `jpeg-turbo` (provides `jpegtran`)
- Build-time dependency: `gleam`

## Icons

`icons/<token>.png`, 512 × 512, is the icon the Apoena Store shows on a cask's card.

## Upgrading

```sh
brew update && brew upgrade tinyimg
```
