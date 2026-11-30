# Changelog

## v1.2 (2026-11-06) — swipe fix
- Swipe direction flipped to gallery style: swipe LEFT = next slide,
  swipe RIGHT = previous slide.
- Hold-to-exit timer cancelled once the finger moves >10px, so a slow
  swipe never triggers an exit.
- Swipe threshold lowered 50px → 30px; touch listeners added alongside
  pointer events with a shared handler.
- On-screen arrow buttons (‹ / ›) in preset presentations.
- Same signing key as v1.0/v1.1 — installs over v1.1.

## v1.1 (2026-11-06) — slide presets
- Saved slide presets (1–50 slides, per-preset colours/direction/size),
  gallery-style swipe presentation with slide counter, empty slides
  skipped, Copy/Delete presets.
- WebChromeClient added so JS alert/confirm dialogs show.

## v1.0 (2026-11-06) — first release
- Type a message → SHOW FULL SCREEN on a chosen background colour
  (White/Black/Yellow/Red/Blue/Green presets + custom hex), text colour
  presets + custom hex.
- Direction: Auto / Vertical / Horizontal (locks orientation).
- Auto-fit text size (binary search, max = manual slider up to 300px)
  plus manual slider 20–300px, bold, centre/left, live preview,
  last 5 messages.
- Exit: hold 1s, tap top centre, or Back. 100% offline, zero permissions.
