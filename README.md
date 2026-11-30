# FullScreen Text

Type a message, press SHOW FULL SCREEN, and the text fills the whole screen
on the background colour you choose — for showing feelings / a message to
someone clearly without talking. v1.1 adds saved slide presets you swipe
through like photos in a gallery.

Package: `com.crazyboss.fullscreentext` — version 1.2 (versionCode 3).
100% offline. No permissions. No internet. No account. No key needed.

## What v1.0 does

- Type text, tap **SHOW FULL SCREEN**
- Background colour: White, Black, Yellow, Red, Blue, Green presets, or any
  custom hex colour (#RRGGBB) via text field or colour picker. White default.
- Text colour: same presets + custom hex. Black default.
- Direction: Auto / Vertical (portrait) / Horizontal (landscape) — locks the
  screen orientation while showing.
- Text size: **Auto-fit ON by default** — binary-searches the biggest font
  (up to the manual size, max 300px) that fits the screen, so short text is
  huge and long text shrinks to fit. **Manual slider 20–300px** sets the
  maximum when auto-fit is on, or the exact size when auto-fit is off.
- Bold toggle, centre/left align, live preview with your colours.
- Recent messages: last 5 saved, tap "Use this" to reload one.
- Exit the full screen: hold anywhere 1 second, tap the top centre, or Back.
  A single tap does nothing, so the message stays up while you show it.
- Screen stays on while showing.

## What v1.1 adds (slide presets + gallery swipe)

- **Slide presets** — saved on the phone (localStorage, same mechanism as
  settings/history). Create a preset with any name and any slide count
  (1–50, e.g. 5, 19, 20). Tap **Edit** to type the text for each slide
  (Slide 1, Slide 2, …), **START** to present it, **Copy** to duplicate it,
  **Delete** to remove it (with a confirm dialog).
- Each preset keeps its own colours, direction, auto-fit/manual size, bold
  and alignment — they save with the preset, and load back when you edit it.
  The v1.0 single-text mode (type one message → SHOW FULL SCREEN) still
  works unchanged.
- **Gallery-style presentation** — one slide at a time, same auto-fit sizing
  as v1.0. **Swipe right → next slide, swipe left → previous slide**
  (horizontal swipe over 50px, snaps to one slide). A small counter
  ("3 / 19") shows bottom-right. Empty slides are skipped. At the last
  slide, swiping right does nothing; at the first, swiping left does nothing.
- Exits unchanged: hold 1s, tap top centre, or Back. A swipe is never
  mistaken for an exit tap (swipes over 50px change slides instead).
- Fix: added a `WebChromeClient` so JS `alert()`/`confirm()` dialogs
  (delete-preset confirm, "type some text first") actually show — without
  it a WebView silently swallows them.

## Phone test (pending — v1.1)

1. Install over v1.0, check Settings shows **1.1** (photo/settings carry over).
2. Create a 5-slide preset, type 5 texts, tap START, swipe right through
   all 5 and back left — check the counter (1/5 … 5/5).
3. Create a 19-slide preset; leave one slide empty and confirm it is skipped.
4. Close and reopen the app — presets are still there.
5. Confirm the old single-text mode still works (type one message → Show).
6. Delete a preset (confirm dialog appears); copy a preset.

## Phone test (pending — v1.0)

1. Install, check Settings shows **1.0**.
2. Type a short message, background White, text Black, Horizontal — tap Show.
   Text should fill the wide screen, huge.
3. Type a long paragraph, same settings — text should shrink to fit, nothing cut off.
4. Turn Auto-fit OFF, set size 40px — text shows at 40px exactly.
5. Try Yellow background + Black text, and Vertical.
6. Exit with hold-1s, top-centre tap, and Back — all three should work.

## Files

- Source: `app/src/main/` (AndroidManifest, Java WebView shell, `assets/index.html` UI)
- Build: `build.sh` (aapt2 + javac + d8 + zipalign + apksigner, no Gradle).
  Signing needs `FULLSCREEN_STORE_PASSWORD` / `FULLSCREEN_KEY_PASSWORD` /
  `FULLSCREEN_KEY_ALIAS` in the environment (or a local `KEYSTORE_NOTE.txt`
  beside `build.sh`). Keystores and passwords are never committed.
- Launcher icons: `app/src/main/res/mipmap-*/ic_launcher.png` (binary PNGs —
  add them locally before building if your checkout does not have them).
- APK: `FullScreenText-v1.2.apk` (versioned filename, never overwritten)

## v1.2 — swipe fix (2026-11-06)
User reported swiping between slides did not work in v1.1. Four fixes in assets/index.html:
- Swipe direction flipped to gallery style: swipe LEFT = next slide, swipe RIGHT = previous slide (v1.1 had it backwards, so a natural swipe on slide 1 did nothing).
- Hold-to-exit timer is now cancelled on pointermove/touchmove once the finger moves >10px, so a slow swipe can never trigger an exit.
- Swipe threshold lowered 50px → 30px; touchstart/touchend listeners added alongside pointer events, sharing one handler with a gestureDone guard so a swipe is never handled twice.
- On-screen arrow buttons (‹ left edge, › right edge, ~64dp, semi-transparent in the text colour) in preset presentations — tap › = next, ‹ = previous. They stop propagation so they never trigger exit logic.
Exits unchanged: hold 1s, tap top centre, Back. Same key as v1.0/v1.1 (installs over v1.1).
