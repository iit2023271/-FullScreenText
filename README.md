# FullScreen Text 🖥️

![Version](https://img.shields.io/badge/version-1.2-blue)
![Platform](https://img.shields.io/badge/platform-Android-green)
![Min SDK](https://img.shields.io/badge/min%20SDK-26-orange)
![Offline](https://img.shields.io/badge/internet-none-critical)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

> Type a message, press **SHOW FULL SCREEN**, and it fills your whole phone screen in huge text on a background you choose — so you can say something to someone clearly, without talking.

Sometimes you can't (or don't want to) say a thing out loud — a noisy room, a quiet classroom, someone across the street, or just a feeling that's easier to show than to speak. FullScreen Text turns your phone into a big, clear sign: **type it, show it, and the message is impossible to miss.**

## ✨ Features

### 💬 Say it without talking
- Type any message, tap **▶ SHOW FULL SCREEN**, and the text takes over the entire screen — status bar and navigation hidden, screen kept awake while showing
- **Auto-fit ON by default** — the app binary-searches the biggest font (up to your manual size, max 300px) that fits the screen, so a short message like `I AM HAPPY TODAY!` is enormous and a long paragraph shrinks to fit, never cut off
- **Manual size slider (20–300px)** — with auto-fit on it sets the maximum size; with auto-fit off the text shows at exactly that size
- **Live preview** — see exactly how the message will look (colours, size, alignment) before you show it
- **Last 5 messages remembered** — tap one to reload it instead of typing again

### 🎨 Your colours, your direction
- **Background colour:** White, Black, Yellow, Red, Blue, Green presets, or any custom hex (`#RRGGBB`) via text field or colour picker
- **Text colour:** same presets + custom hex
- **Direction:** Auto (follows the phone), Vertical (locks portrait), or Horizontal (locks landscape) while showing
- **Bold** toggle and **centre / left** alignment

### 🎞️ Slide presets — a whole message in pages
- Create a named preset with **1–50 slides** and type a line on each slide
- Each preset saves its **own** colours, direction, size, bold, and alignment — they load back when you edit or present it
- **Gallery-style presentation:** swipe **LEFT = next slide**, **RIGHT = previous slide**, with a small counter (`3 / 19`) at bottom-right; **empty slides are skipped**
- On-screen **‹ › arrow buttons** too, for when swiping isn't convenient
- **Copy** a preset to duplicate it, **Delete** it (with a confirm dialog so it's never an accident)

### 🚪 Exits that don't happen by accident
- A **single tap does nothing** — the message stays up while you show it, even if someone touches the screen
- To exit: **hold anywhere for 1 second**, **tap the top centre**, or press **Back**
- A slow swipe is never mistaken for an exit — the hold-to-exit timer cancels as soon as your finger starts moving

### 🔒 Privacy
- **100% offline, zero permissions.** No `INTERNET`, no camera, no storage — nothing at all
- No account, no ads, no analytics. Your messages and presets live only on your phone

## 📸 Screenshots

> Walkthrough frames recreated in the app's v1.2 style (not photographs of a real phone screen). Real device captures will replace them when available.

| | |
|---|---|
| <img src="assets/screenshots/01-title.png" width="270"><br>Title | <img src="assets/screenshots/02-editor.png" width="270"><br>Message editor |
| <img src="assets/screenshots/03-colours.png" width="270"><br>Colours & size controls | <img src="assets/screenshots/04-display-white.png" width="270"><br>Full screen — white background |
| <img src="assets/screenshots/05-display-yellow.png" width="270"><br>Full screen — yellow background | <img src="assets/screenshots/06-long-text.png" width="270"><br>Long text auto-fits |
| <img src="assets/screenshots/07-slides.png" width="270"><br>Slide presets | <img src="assets/screenshots/08-end.png" width="270"><br>End card |

## 🎬 Demo video

https://github.com/user-attachments/assets/f861b0b2-8586-4455-b546-c79a16f22ae5

Typing a message, picking colours, showing it full screen, auto-fit with long text, and swiping through a slide preset. The video is a recreated walkthrough, not a phone screen recording. Also attached to the [v1.2 release](https://github.com/iit2023271/-FullScreenText/releases/tag/v1.2) if you want to download it.

## 📥 Installation

1. Go to [**Releases**](https://github.com/iit2023271/-FullScreenText/releases) and download the latest APK (`FullScreenText-v1.2.apk`)
2. Open it on your phone and allow "Install unknown apps" if asked
3. That's it — the app asks for no permissions

**Requirements:** Android 8.0+ (API 26+).

> ⚠️ Installing an **older** APK over a newer installed version fails — Android blocks downgrades and the installer reports "package invalid". Always use the latest release.

## 🚀 Usage

**One message:**
1. Type your message
2. Pick a background and text colour (or type a custom hex like `#FFD600`)
3. Choose Direction — Auto, Vertical, or Horizontal — and leave **Auto-fit** on for the biggest possible text (or set an exact size with the slider)
4. Tap **▶ SHOW FULL SCREEN** and hold the phone up
5. To exit: hold the screen for 1 second, tap the top centre, or press Back

**A slide preset:**
1. In the presets section, name it (e.g. `Morning 5`), set the slide count, and tap **Edit**
2. Type the text for each slide; the colours/size you pick save with the preset
3. Tap **START**, then swipe LEFT for the next slide (RIGHT goes back) or tap the **‹ ›** arrows
4. Exit the same way as above

## 🔐 Permissions — why each one

| Permission | Why |
|---|---|
| *(none)* | The app requests **zero permissions** — it needs none to display text |

There is deliberately **no** `INTERNET` permission — the app cannot send anything anywhere, even by accident.

## 🛠️ Building from source

No Gradle, no libraries, no dependencies — plain `aapt2` + `javac` + `d8` + `zipalign` + `apksigner`. The app is a small Java WebView shell (`MainActivity` + a JS bridge for immersive mode and orientation lock) around a single HTML/JS UI (`app/src/main/assets/index.html`).

**Requirements:** JDK 17, Android SDK 34 (`platforms/android-34`, `build-tools/34.0.0`).

```sh
git clone https://github.com/iit2023271/-FullScreenText.git
cd -FullScreenText
./build.sh
```

`build.sh` signs the APK only if it finds a signing keystore and its passwords. It reads `FULLSCREEN_STORE_PASSWORD` / `FULLSCREEN_KEY_PASSWORD` / `FULLSCREEN_KEY_ALIAS` from the environment or from a `KEYSTORE_NOTE.txt` next to the script; the keystore path comes from `FULLSCREEN_KEYSTORE` (point it at your own `.keystore` file). Without them, it leaves an unsigned aligned APK at `build/aligned.apk` and tells you so — an unsigned APK cannot be installed on a phone.

**Signing with your own key (first-time setup, once):**

```sh
keytool -genkeypair -v -keystore full-screen-text.keystore -alias myalias -keyalg RSA -keysize 2048 -validity 10000
```

Then create `KEYSTORE_NOTE.txt` next to `build.sh` (**never committed** — both files are gitignored) and point the build at your keystore:

```
FULLSCREEN_STORE_PASSWORD=<your store password>
FULLSCREEN_KEY_PASSWORD=<your key password>
FULLSCREEN_KEY_ALIAS=myalias
```

```sh
FULLSCREEN_KEYSTORE=./full-screen-text.keystore ./build.sh
```

That produces a signed `build/FullScreenText-v1.2.apk` you can install. Note: an APK signed with your key will not install over a release signed with a different key — uninstall the other one first.

> 📝 One source note: launcher icons are binary PNGs (`app/src/main/res/mipmap-*/ic_launcher.png`). If your checkout doesn't include them, add them locally before building.

## 📜 Version history

| Version | Highlights |
|---|---|
| **1.2** | Swipe fix: gallery direction (LEFT = next), hold-to-exit cancelled on finger movement, lower swipe threshold, on-screen ‹ › arrow buttons |
| **1.1** | Slide presets (1–50 slides, per-preset settings, Copy/Delete), gallery swipe presentation with counter, JS dialogs fixed via `WebChromeClient` |
| **1.0** | First release: type → SHOW FULL SCREEN, colour presets + custom hex, direction lock, auto-fit + manual size, bold/alignment, live preview, last 5 messages |

Full details in [CHANGELOG.md](CHANGELOG.md). The **v1.2 release** carries `FullScreenText-v1.2.apk` — **download the latest release**.

## ❓ FAQ

**How do I get out of the full-screen display?**
Hold anywhere on the screen for 1 second, tap the top centre, or press Back. A quick tap does nothing on purpose, so the message can't vanish while you're showing it.

**My text is very long — will it be cut off?**
Not with Auto-fit on (the default): the font shrinks until everything fits. With Auto-fit off, the text shows at exactly your chosen size and very long text may need scrolling.

**Which way do I swipe between slides?**
Like a photo gallery: swipe **LEFT** for the next slide, **RIGHT** for the previous one. The ‹ › arrows on the screen edges do the same thing.

**Does it work without internet?**
Yes — it has no internet permission at all (in fact, no permissions of any kind) and works fully offline.

**Why did an old APK say "package invalid"?**
Android blocks installing an older version over a newer one. Use the latest release.

**Is v1.2 fully tested?**
Honestly: the v1.2 swipe fix is built and verified in simulation, but the final on-phone test of the new swipe behaviour is still pending. If a swipe misbehaves on your phone, please open an issue with your Android version and what happened.

## 🤝 Contributing

Issues and pull requests are welcome. Two ground rules: keep the app **fully offline with zero permissions** and **framework-only** (no new libraries without discussion).

## 📄 License

MIT — see [LICENSE](LICENSE). Copyright © 2026 Saladi Vishnu Vardhan (Crazyboss).
