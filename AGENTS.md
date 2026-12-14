# Agent notes — ANChor

## After finishing development work

When you complete a change that affects the running app (Swift sources, `Package.swift`, bundle script, or anything users launch), **rebuild and relaunch** before considering the task done — do not leave the user on a stale `/Applications/ANChor.app` or an old process holding RFCOMM.

Preferred one-shot (from repo root):

```bash
./scripts/rebuild-and-run.sh
```

That quits any running ANChor, release-builds, bundles `ANChor.app`, installs to `/Applications`, and opens it.

- Use `./scripts/rebuild-and-run.sh --no-install` if you should only open `./ANChor.app` and not touch `/Applications`.
- Use `./scripts/rebuild-and-run.sh --no-open` if you only need artifacts (e.g. CI-style verify).
- Details: [docs/build-and-test.md](docs/build-and-test.md).

Do **not** skip the quit step: only one client can own Bose RFCOMM channel 2.

## Project facts (short)

- macOS menu bar app; entry point `Sources/ANChor/main.swift`.
- Talks to Bose devices over Classic Bluetooth RFCOMM channel 2 using BMAP.
- Runtime log: `/tmp/bosecontrol.log`.
- Keep changes focused; prefer extending `BoseManager` / menu UI in place unless a split is clearly needed.

## Docs to prefer

- User-facing overview: [README.md](README.md)
- Local build/test workflow: [docs/build-and-test.md](docs/build-and-test.md)
