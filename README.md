# hsuk-io / homebrew-tap

The [Homebrew](https://brew.sh) tap for HSUK tools (ReACKs, KVault and R2Facts). It installs prebuilt binaries on macOS and Linux, for both Intel (amd64) and Apple Silicon / ARM (arm64). New tools are added here as they are released.

## Install

```sh
brew tap hsuk-io/tap
brew trust hsuk-io/tap
brew install <formula>
```

Since Homebrew 6.0, formulas from taps outside Homebrew itself only load once
you trust them ([Tap Trust](https://docs.brew.sh/Tap-Trust)). `brew trust
hsuk-io/tap` trusts this whole tap, once per machine. To trust a
single formula instead, run `brew trust --formula hsuk-io/tap/<formula>`.

Or install a formula directly without tapping first (after trusting it):

```sh
brew install hsuk-io/tap/<formula>
```

To see everything the tap provides:

```sh
brew search hsuk-io/tap/
```

## Formulae

Every formula lives in [`Formula/`](Formula/), one file per tool. To see what a formula installs, its current version and its licence:

```sh
brew info hsuk-io/tap/<formula>
```

## Moving from get-everything-cloud/tap

This tap was `get-everything-cloud/tap` until December 2026. Move each
installed formula once (the names are unchanged):

```sh
brew uninstall <formula>
brew untap get-everything-cloud/tap
brew tap hsuk-io/tap
brew trust hsuk-io/tap
brew install <formula>
```

## Upgrade

```sh
brew update
brew upgrade <formula>
```

## Uninstall

```sh
brew uninstall <formula>
brew untap hsuk-io/tap
```

## Verify an install

Each formula includes a test that runs the installed binary's `version` command:

```sh
brew test <formula>
```

Binaries are downloaded from `get.hsuk.io`, and Homebrew checks each download against the SHA-256 in the formula before installing it.

## How this tap is maintained

Formulae are updated automatically by each tool's release pipeline when a new version is published, so please don't open pull requests to bump versions. Issues about installing through Homebrew are welcome.

## Licence

Each formula declares the licence of the tool it installs. `brew info` shows it.
