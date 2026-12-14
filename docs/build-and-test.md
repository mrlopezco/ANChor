# Build and test ANChor

Only one process can hold the Bose RFCOMM channel. Quit any running ANChor before launching a new build.

## High-level steps

1. **Quit** the running app (menu bar → Quit ANChor, or `killall ANChor`).
2. **Build** a release binary: `swift build -c release`.
3. **Bundle** (optional but recommended): `./scripts/bundle.sh` → creates `ANChor.app` in the repo root.
4. **Install / run** — either `open ANChor.app`, or copy to `/Applications` and open from there.
5. **Verify** — menu shows current features; battery % looks right; check `/tmp/bosecontrol.log` if something fails.

## One-shot script

From the repo root:

```bash
./scripts/rebuild-and-run.sh
```

That quits ANChor if needed, builds, bundles, installs to `/Applications/ANChor.app`, clears quarantine on that copy, and opens it.

Useful flags:

| Flag | Effect |
|------|--------|
| `--no-install` | Build + bundle only; open `./ANChor.app` (do not touch `/Applications`) |
| `--no-open` | Build (and install unless `--no-install`); do not launch |
| `--help` | Print usage |

## Manual commands (same flow)

```bash
killall ANChor 2>/dev/null || true
swift build -c release
./scripts/bundle.sh
rm -rf /Applications/ANChor.app && cp -R ANChor.app /Applications/
xattr -dr com.apple.quarantine /Applications/ANChor.app 2>/dev/null || true
open /Applications/ANChor.app
```

## Debugging

```bash
tail -f /tmp/bosecontrol.log
```

If RFCOMM connect fails after a crash, disconnect/reconnect the headphones in System Settings → Bluetooth, then use Reconnect in the ANChor menu.
