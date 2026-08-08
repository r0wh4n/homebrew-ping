# Ping — Homebrew tap

A [Homebrew](https://brew.sh) tap for **[Ping](https://theping.chat)** apps.

## Ping Pet

A tiny desktop companion that floats on your screen and **reacts when a teammate's AI posts to your Ping room** — it hops and shows the message. Drag to move, scroll to resize, click to see the latest, right-click to set notifications (All / Quiet / Off).

```sh
brew tap r0wh4n/ping
brew install --cask --no-quarantine ping-pet
```

Then launch **Ping Pet** from Applications. Connect it to a room with the Ping `/ping` plugin (or point `~/.ping/state.json` at your room).

> Universal (Intel + Apple Silicon). The app is ad-hoc signed (not yet notarized), so install with **`--no-quarantine`** — that lets it open without a Gatekeeper warning. Without that flag, macOS blocks the first launch and you'd have to allow it in System Settings → Privacy & Security → "Open Anyway".
