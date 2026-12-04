# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow [Semantic Versioning](https://semver.org).

## [2.0.0] - 2026-12-04

The first release since 2017. See [MIGRATION.md](MIGRATION.md) to upgrade from 1.x.

### Added
- Font Awesome 7.3.1 Free: 2,163 icons in `FA.Solid`, `FA.Regular` and `FA.Brands`, generated from the official metadata by `tools/generate.py`.
- `FA.Icon`, lookup by name and alias (`FA.Icon(name:)`, #83), VoiceOver labels.
- SwiftUI: `Text(fa:)`, `Image(fa:)`, `Label(_:fa:)`, `FAIconView`, `.faIcon(size:relativeTo:color:)`, `Font.fontAwesome`, icons in localized text (#107).
- AppKit for macOS: `NSImage(icon:size:)`, `NSFont.fontAwesome`, `NSButton`, `NSImageView`, `NSTextField` (#22).
- `iconColor:` in `setFAText` (#71) and the icon centered on the text (#27).
- `shadow:` in `UIImage(icon:size:…)` (#94).
- Removing an icon with `faIcon = nil` and `setFAIcon(icon: nil, forState:)` (#74).
- Swift Package Manager, macOS, tvOS and visionOS.
- Tests with Swift Testing, GitHub Actions, SwiftUI example app.

### Changed
- Swift 6 with strict concurrency, iOS 15 minimum.
- `size` in `setFAText` sets the text size, `iconSize` only the icon (#65).
- Bar button items, tab bar items, segments, steppers and sliders use template images that follow `tintColor` (#99).
- Bar button items no longer set attributes for the selected state (#100).

### Deprecated
- `FAType` and the 1.x members that take it. They map the Font Awesome 4.7 names to Font Awesome 7.

### Removed
- Font Awesome 4.7 and the `FontAwesome.ttf` font.
- New versions on the CocoaPods trunk, which is read-only since December 2, 2026. Use the Git tag (see README).

## [1.7.2] - 2017-11-26

Last 1.x release: Swift 4, Font Awesome 4.7.0, CocoaPods.

[2.0.0]: https://github.com/Vaberer/Font-Awesome-Swift/releases/tag/2.0.0
[1.7.2]: https://github.com/Vaberer/Font-Awesome-Swift/releases/tag/1.7.2
