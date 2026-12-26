<div align="center">

<img src="assets/icon.png" alt="BharatBox" width="96" height="96" />

# BharatBox for Umbrel

**Your family's private cloud — photos, files, and more, on your own hardware.**

[![Website](https://img.shields.io/badge/website-bharatbox.cloud-blue)](https://bharatbox.cloud)
[![GitHub](https://img.shields.io/badge/GitHub-itspsr%2Fbharatbox-black)](https://github.com/itspsr/bharatbox)
[![License: AGPL-3.0](https://img.shields.io/badge/license-AGPL--3.0-green)](https://github.com/itspsr/bharatbox/blob/main/LICENSE)
[![Version](https://img.shields.io/badge/version-v3.0.0--beta.1-orange)](https://github.com/itspsr/bharatbox/releases)

</div>

This repository is the official **community app store** for [BharatBox](https://bharatbox.cloud) on [Umbrel](https://umbrel.com). Add it to your Umbrel and install BharatBox in one click — no terminal, no manual Docker setup.

BharatBox is a free, open-source, self-hosted alternative to Google Photos and Google Drive. It turns hardware you already own into a private cloud for your family: photo backup and browsing, Drive, Vault, Sheets, Notes, Reminders, and Study Hub — in English, Hindi, and Hinglish, with no monthly software fee.

## Install on Umbrel

1. Open your Umbrel dashboard and go to the **App Store**.
2. Click **⋯** (top right) → **Community App Stores**.
3. Add this store URL:

   ```text
   https://github.com/itspsr/umbrel-app-store
   ```

4. Open the **BharatBox by itspsr** store, select **BharatBox**, and click **Install**.
5. After installation, open BharatBox from your Umbrel home screen and create your first account.

> **Beta notice:** BharatBox v3.0.0-beta.1 is a public beta. Please keep an independent second backup of anything important while testing, and report issues on [GitHub](https://github.com/itspsr/bharatbox/issues).

## What's inside

| Path | Purpose |
| --- | --- |
| `umbrel-app-store.yml` | Community store definition (store ID: `itspsr`) |
| `itspsr-bharatbox/umbrel-app.yml` | Umbrel app manifest |
| `itspsr-bharatbox/docker-compose.yml` | App services, digest-pinned images |
| `itspsr-bharatbox/exports.sh` | Per-install secrets derived via Umbrel entropy |
| `assets/` | Store icon and gallery screenshots |

## How it runs

- **Images:** `ghcr.io/itspsr/bharatbox-app` and `ghcr.io/itspsr/bharatbox-storage`, pinned by digest, built for both `linux/amd64` and `linux/arm64` — so it runs on Umbrel Home, Raspberry Pi, and x86 home servers alike.
- **Data:** Everything lives under the app's data directory on your Umbrel (`data/db`, `data/objects`, `data/redis`, `data/credentials`). Uninstalling through Umbrel follows Umbrel's normal app-data behaviour — back up before removing if you want to keep your files.
- **Secrets:** Database, storage, auth, and Redis credentials are derived per-install from Umbrel's app entropy; nothing is shared between installations and no default passwords are used.
- **Access:** The web UI sits behind your Umbrel login. The `/api/*` routes are reachable by BharatBox's own mobile/desktop clients and are protected by BharatBox's own authentication.

## Updating

When a new BharatBox release ships, this store is updated with the new version and image digests, and Umbrel will offer the update like any other app. Your data and accounts carry over.

## Support and feedback

- **Try the demo first:** [bharatbox.cloud/try.html](https://bharatbox.cloud/try.html)
- **Documentation:** [bharatbox.cloud](https://bharatbox.cloud)
- **Bug reports and feature requests:** [github.com/itspsr/bharatbox/issues](https://github.com/itspsr/bharatbox/issues)
- **Source code:** [github.com/itspsr/bharatbox](https://github.com/itspsr/bharatbox)

BharatBox is developed in the open by [@itspsr](https://github.com/itspsr). If it helps your family, a ⭐ on the [main repository](https://github.com/itspsr/bharatbox) helps other families find it.

## License

BharatBox is free and open-source software licensed under [AGPL-3.0](https://github.com/itspsr/bharatbox/blob/main/LICENSE).
