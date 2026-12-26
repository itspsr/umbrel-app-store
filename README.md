# BharatBox Umbrel community app store (ready to publish, not yet published)

Built 26 Dec 2026 from `umbrel-packaging-plan.md`. GHCR images are public + multi-arch:
- `ghcr.io/itspsr/bharatbox-app:v3.0.0-beta.1@sha256:d1f20d7e063e01178d858ca8722c2fffa8146e976471bb503ccc43e11cac5522`
- `ghcr.io/itspsr/bharatbox-storage:v3.0.0-beta.1@sha256:1066451269e4150d451eee3d879fbc0242f5199700429e465aed39e0bf41cd12`
- Third-party pins fetched from Docker Hub registry 26 Dec 2026: `postgres:17@sha256:00bac32e…`, `redis:8-alpine@sha256:7c001f90…`, `node:24-bookworm-slim@sha256:57701ab7…` (all amd64+arm64).

## Structure
```text
umbrel-app-store.yml          # store id: itspsr
itspsr-bharatbox/
  umbrel-app.yml              # manifest, port 8931, category files
  docker-compose.yml          # digest-pinned, app_proxy, bind mounts under ${APP_DATA_DIR}/data
  exports.sh                  # derive_entropy secrets (db/s3/auth/redis)
  data/{db,objects,redis,credentials/{db,storage,auth,push}}/.gitkeep
assets/{icon.png,gallery-1..3.webp}
```

## Decisions
- Community store first (official store gate: established apps); app id prefixed `itspsr-bharatbox`.
- Secrets: plan option (a) — keep `initialize`, feed derived values as env; VAPID keys generated once, persisted under data/credentials/push.
- Redis gets a derived password (shared Umbrel network is untrusted); worker REDIS_URL updated.
- `PROXY_AUTH_WHITELIST: "/api/*"` so mobile/desktop clients (no Umbrel cookie) can reach the API; BharatBox's own auth protects those routes. Web UI stays behind Umbrel login.
- `PUBLIC_ORIGIN: http://${DEVICE_DOMAIN_NAME}:${APP_PROXY_PORT}`.
- Icon/gallery URLs assume the store repo is `github.com/itspsr/umbrel-app-store` on branch `master` — adjust if the repo name/branch differs.

## To publish (needs Pratik's go-ahead)
1. Create public repo `itspsr/umbrel-app-store`, push this folder's contents to its root.
2. On an Umbrel: App Store → ⋯ → Community App Stores → add `https://github.com/itspsr/umbrel-app-store`.
3. Share that URL on bharatbox.cloud / README / releases.

## Open test items (need a real umbrelOS device or VM — not done yet)
- Install from community store → first-run account creation → photo upload → app restart → data persists.
- PUBLIC_ORIGIN redirects/cookies/push over http and https origins.
- /api/* whitelist: mobile/desktop client login + upload without Umbrel cookie; confirm nothing sensitive is exposed beyond BharatBox auth.
- Port 8931 clash check via official linter: in a getumbrel/umbrel-apps fork run `npm run lint:apps -- itspsr-bharatbox --check-images` (folder copied in) and fix any findings.
- Update flow: bump version + image digests together on each release.
