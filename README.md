# <img src="assets/brand/bimeron.png" alt="" width="32" height="32" align="absmiddle"> Bimeron Homebrew Tap

This tap lets you install and update Bimeron Direct with Homebrew. Bimeron Direct
is a macOS VPN client that uses [Bimeron Core](https://github.com/bimeron/bimeron-core)
to connect using your access profile.

[![Bimeron Direct 0.5.0 prerelease](https://img.shields.io/badge/0.5.0-prerelease-orange)](https://github.com/bimeron/bimeron-apple/releases/tag/v0.5.0)
[![macOS 14 or later](https://img.shields.io/badge/macOS-14%2B-blue)](#requirements)
[![Universal 2](https://img.shields.io/badge/Universal_2-Apple_silicon_%2B_Intel-lightgrey)](#requirements)

**Start here:** [Install](#install) · [First connection](#first-connection) · [Update](#update) · [Uninstall](#uninstall) · [Cask](Casks/bimeron.rb)

**Version 0.5.0 is a prerelease for testing.** End-to-end VPN testing is still pending.
See the [release notes](https://github.com/bimeron/bimeron-apple/releases/tag/v0.5.0)
for details about this build.

## Requirements

- macOS 14 (Sonoma) or later on an Apple silicon or Intel Mac (Universal 2).
- [Homebrew](https://brew.sh/) to install the app.
- A compatible access profile to connect.

## Install

```sh
brew install --cask bimeron/tap/bimeron
```

Homebrew downloads the signed and notarized disk image from the Bimeron Apple
release and verifies its SHA-256 checksum before installing the app.

## First connection

1. Open **Bimeron Direct** from Applications.
2. When macOS prompts you, approve the Bimeron system extension and allow the app
   to add a VPN configuration. Follow any instructions in System Settings.
3. Import your access profile, select it, and connect.

Bimeron Direct stores profiles separately. If you use the App Store or TestFlight
edition, import your profiles again in Bimeron Direct.

## Update

The cask pins a specific version and checksum. New releases are reviewed manually.
Once the tap includes a newer version, run:

```sh
brew update
brew upgrade --cask bimeron/tap/bimeron
```

## Uninstall

Disconnect the VPN and quit Bimeron Direct, then run:

```sh
brew uninstall --cask bimeron/tap/bimeron
```
