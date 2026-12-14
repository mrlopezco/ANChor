# Roadmap — possible features

Ideas that fit ANChor’s menu-bar + BMAP scope. Not committed work; pick from here when planning a pass.

## High value / natural next steps

- **Wind Block toggle** — expose the `wind` byte already read/written via `[31.10]`
- **Spatial Audio control** — off / still (Cinema-style) / motion (Immersion-style) via `[31.10]` `spatial`
- **Adaptive Audio (true)** — if a future firmware/`auto_cnc` path appears; today Noise Level is the manual NC↔Transparency blend
- **Global hotkeys** — system-wide Noise Cancellation / Transparency / Off / CNC bump without opening the menu
- **Shortcuts / Raycast** — URL scheme or CLI so other tools can switch modes
- **Device picker** — choose among multiple paired Bose devices instead of first match
- ~~**Launch at Login**~~ — done (SMAppService toggle in popover)
- ~~**Connection reliability**~~ — done (BT connect notifications, backoff, clean RFCOMM reopen)
- ~~**SwiftUI popover**~~ — done (AirPods / Control Center–style noise tiles)

## Protocol features (BMAP, mostly unauthenticated)

- **Sidetone** — call self-voice level via `[1.11]`
- **Multipoint on/off** — `[1.10]`
- **Firmware / About** — show `[0.5]` version (and product name from `[1.2]`) in the menu
- **Named custom mode slots** — read/write editable profiles via `[31.1]` / `[31.6]` (slots 5–10)
- **Favorites** — which modes the headset button cycles (`[31.8]`)
- **Active source / paired list** — show what’s connected or playing (`[5.1]`, `[4.4]` / `[4.5]`)
- **Auto play/pause & auto-answer** — read/write `[1.24]`, `[1.27]` if useful in the menu

## Automation & UX

- **macOS Focus integration** — map Focus modes → Noise Cancellation / Transparency / Off (needs Focus APIs / permissions)
- **Per-app rules beyond meetings** — e.g. Transparency for Maps, Noise Cancellation for IDE (user-defined list)
- **Richer low-battery UX** — configurable threshold, case battery for earbuds, charging state if available
- **Menu bar customization** — show CNC level or EQ preset name in the bar
- **Popover polish** — closer Liquid Glass / macOS Control Center parity, compact vs expanded layouts
- **Better SF Symbol / mode icon set** — especially for Custom and Off

## Platform & packaging

- **Notarized releases** — fewer Gatekeeper hurdles for download users
- **Sparkle / update check** — in-app “update available”
- **Wider device testing** — QC Ultra 1st-gen buds, QC45, NC700, etc. (channel / feature quirks)
- **Linux/Windows** — out of scope while tied to `IOBluetooth`; would need a different BT stack (see bosectl)

## Explicitly lower priority / hard

- Cloud ECDH auth / Bose account flows for auth-gated `SET` operators
- Full Bose Music feature parity (product tours, cloud sync, voice prompts library)
- Controlling non-BMAP Bose gear (speakers, soundbars)

## Done recently (for orientation)

- Headphone battery parsing (QC Ultra 2 HP)
- Immersion / Cinema / Off
- Live CNC via `[31.10]`
- EQ presets via `[1.7]`
- Opt-in Meetings → Noise Cancellation
- Low-battery notifications
- Apple-aligned mode names (Noise Cancellation / Transparency / Off)
- Control Center–style SwiftUI popover
- Launch at Login + improved BT/RFCOMM reconnect
- `scripts/rebuild-and-run.sh` + build docs

When implementing something from this list, prefer extending the existing BMAP session in `Sources/ANChor/main.swift` and keep the menu-bar workflow snappy. Rebuild with `./scripts/rebuild-and-run.sh` when finishing a feature (see [build-and-test.md](build-and-test.md)).
