# <img src="assets/brand/bimeron.png" alt="" width="32" height="32" align="absmiddle"> Bimeron Homebrew Tap

This tap installs Bimeron Direct on macOS and Bimeron Desktop on Ubuntu through
Homebrew. Both VPN clients use [Bimeron Core](https://github.com/bimeron/bimeron-core)
to connect using your access profile.

[![Bimeron Direct 0.5.0 prerelease](https://img.shields.io/badge/Bimeron_Direct-0.5.0_prerelease-orange)](https://github.com/bimeron/bimeron-apple/releases/tag/v0.5.0)
[![macOS 14 or later](https://img.shields.io/badge/macOS-14%2B-blue)](#requirements)
[![Universal 2](https://img.shields.io/badge/Universal_2-Apple_silicon_%2B_Intel-lightgrey)](#requirements)
[![Ubuntu 22.04 or later on amd64 and arm64](https://img.shields.io/badge/Ubuntu_22.04%2B-amd64_%2B_arm64-blue)](#requirements)

**Start here:** [Install](#install) · [First connection](#first-connection) · [Update](#update) · [Uninstall](#uninstall) · [Cask](Casks/bimeron.rb)

**Bimeron Direct 0.5.0 is a prerelease for testing.** End-to-end VPN testing is still pending.
See the [release notes](https://github.com/bimeron/bimeron-apple/releases/tag/v0.5.0)
for details about this build. For Ubuntu package details, see the
[Bimeron Desktop 0.5.0 release](https://github.com/bimeron/bimeron-desktop/releases/tag/v0.5.0).

## Requirements

- macOS 14 (Sonoma) or later on an Apple silicon or Intel Mac (Universal 2).
- Ubuntu 22.04 or newer on amd64 or arm64, with systemd, polkit and sudo access.
- [Homebrew](https://brew.sh/) to install the app.
- A compatible access profile to connect.

## Install

```sh
brew install --cask bimeron/tap/bimeron
```

If Homebrew prompts you to trust the cask, run
`brew trust --cask bimeron/tap/bimeron`, then retry the install.

Homebrew verifies the SHA-256 checksum on both platforms. On macOS, it installs
the signed and notarized disk image. On Ubuntu, it installs the Bimeron Desktop
DEB through APT, which needs administrator privileges.

## First connection

On Ubuntu, open **Bimeron Desktop** from the applications menu. Follow the
service setup prompt, import your access profile, and connect.

On macOS:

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

Disconnect the VPN and quit Bimeron, then run:

```sh
brew uninstall --cask bimeron/tap/bimeron
```

On Ubuntu, uninstalling keeps your profiles, settings, and the Core service.
To remove the service too, run these commands before uninstalling the cask:

```sh
sudo bimeron-core service stop
sudo bimeron-core service uninstall
```
