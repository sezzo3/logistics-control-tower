# Logistics Control Tower — desktop & mobile (Tauri)

One codebase, five platforms: Windows, macOS, Linux, Android, iOS.

## Build locally
```bash
cp ../index.html dist/index.html
npm install
npx tauri dev        # run
npx tauri build      # installers for your OS (.exe / .dmg / AppImage)
npx tauri android init && npx tauri android build --apk
npx tauri ios init && npx tauri ios build   # Mac + Xcode required
```

## CI
`.github/workflows/release.yml` builds Windows/macOS/Linux installers into a draft GitHub Release and an Android debug APK artifact. iOS/App Store builds run on a Mac with Xcode and an Apple Developer account.

Unsigned builds may show an OS warning on first open. Code signing (Apple Developer / Windows certificate) removes it.
