# Changelog

All notable changes to **Typewriter** are documented in this file.

## 1.5.0 - 2026-12-24

- Removed the Crystal X-Ray and Blueprint themes; the Classic keyboard look is now the only view.
- Much smaller APK: arm64-only build, obfuscated, minified, shrunk resources and a compressed logo.
- Fixed update installs: one stable signing key (the same key that signed 1.1.0) is now kept encrypted in the repo and reused by every build, and CI fails instead of silently generating a new key. If a phone still refuses the update, uninstall the old copy once, then install; future updates install over the top.
- Kept: Arabic and English layouts, globe language button, decorative A, instant offline translation, pinned clipboard, light/dark, sounds and haptics. No internet permission.

## [1.4.0] - 2026-12-24  - Standard QWERTY English layout and exact standard Arabic layout (11/11/10 rows, all 28 letters plus ء ى ة) as proper porcelain lever keys with the same raised metal levers, movement and sounds; ڨ پ چ ڤ گ on long-press. - Bottom bar: 123, comma, emoji, space with language name (English / العربية), full stop, enter. No top toolbar buttons added. - Globe language button and big decorated-A button at the same level, symmetrical; Arabic decorative ornament (shadda crown, superscript-alef flourish, tatweel). - Download: https://github.com/mido-mb/Typewriter/releases/download/v1.4.0/Typewriter-1.4.0.apk  ## [1.0.0] - 2026-11-28

### Added
- **Unified Open-Source Monorepo**: Combined the Flutter + Kotlin Android IME & Companion App (`app/`) and the React + Three.js 3D Landing Page (`web/`) into `The-habib/Typewriter`.
- **Android IME & Companion App (`app/`)**:
  - 32-key mechanical typewriter layout (`ABC`, `123`, `#+=` layers) with committed plunge kinematics and 17 steel lever bars.
  - Classic, Crystal X-Ray, and Blueprint mechanism views + `0.25×` slow-motion mode.
  - Native `SoundPool` playback for 7 sampled WAV strikes and 3 haptic feedback levels.
  - 4,770-word offline predictive text, Spacebar cursor trackpad, Backspace swipe-left word delete, chorded Shift/123 drag, Emoji drawer, 15-item Clipboard history, and Voice input.
- **3D Showcase & SEO (`web/`)**:
  - Updated branding, official Typewriter logo, multi-size `.ico`/PNG favicons, PWA manifest, and 1200×630 Open Graph social card.
  - Hybrid sampled-WAV + procedural Web Audio engine matching the Android IME sound profile.
  - Real Android screenshots, technical specification strips, and functional Open-Source Release & Quick-Start hub.
  - Technical SEO (`robots.txt`, `sitemap.xml`, canonical tags, Schema.org JSON-LD) and GitHub Actions CI/CD + GitHub Pages deployment.
