<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/banner-dark.png">
  <img alt="Font Awesome Swift: Font Awesome 7 icons for SwiftUI, UIKit and AppKit" src="resources/banner-light.png" width="100%">
</picture>

<p align="center">
  <a href="https://github.com/Vaberer/Font-Awesome-Swift/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/Vaberer/Font-Awesome-Swift/actions/workflows/ci.yml/badge.svg"></a>
  <img alt="Swift 6" src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white">
  <img alt="Platforms" src="https://img.shields.io/badge/iOS%2015%20%7C%20macOS%2012%20%7C%20tvOS%2015%20%7C%20visionOS-blue">
  <img alt="Font Awesome 7.3.1" src="https://img.shields.io/badge/Font%20Awesome-7.3.1-528DD7">
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-lightgrey"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#swiftui">SwiftUI</a> ·
  <a href="#uikit">UIKit</a> ·
  <a href="#appkit">AppKit</a> ·
  <a href="#example-app">Example app</a> ·
  <a href="MIGRATION.md">Migrating from 1.x</a>
</p>

All 2,163 free [Font Awesome 7](https://fontawesome.com/search?ic=free) icons as type-safe Swift enums,
with SwiftUI views, UIKit and AppKit extensions. Autocomplete finds every icon, the compiler catches typos,
and the fonts register themselves.

```swift
import FontAwesomeSwift

Text(fa: .solid(.house))
Label("Settings", fa: .solid(.gear))
Text("Made with \(fa: .solid(.heart)) in Swift")
```

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/swiftui-dark.png">
  <img alt="SwiftUI code next to the icons it renders" src="resources/swiftui-light.png" width="100%">
</picture>

## Features

- **Every free icon, type-safe**: `FA.Solid`, `FA.Regular` and `FA.Brands`, named like on fontawesome.com.
- **SwiftUI**: `Text(fa:)`, `Image(fa:)`, `Label(_:fa:)`, `FAIconView`, icons inside localized text.
- **UIKit and AppKit**: images, labels, buttons, bars, text fields, steppers, sliders.
- **Accessible**: every icon has a VoiceOver label and scales with Dynamic Type.
- **Swift 6** with strict concurrency, no dependencies, no `Info.plist` setup.
- **Always current**: the icon list is generated from the official Font Awesome metadata.

## Installation

### Swift Package Manager

In Xcode choose **File › Add Package Dependencies…** and enter:

```
https://github.com/Vaberer/Font-Awesome-Swift
```

Or add it to `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Vaberer/Font-Awesome-Swift.git", from: "2.0.0"),
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "FontAwesomeSwift", package: "Font-Awesome-Swift"),
    ]),
]
```

| Requirement | Version |
|---|---|
| Xcode | 16 or newer (Swift 6), tested with 27.2 |
| iOS / iPadOS | 15+ |
| macOS | 12+ |
| tvOS | 15+ |
| visionOS | 1+ |

### CocoaPods

> [!NOTE]
> The CocoaPods trunk became [read-only on December 2, 2026](https://blog.cocoapods.org/CocoaPods-Specs-Repo/)
> and ends at 1.7.2. Install 2.x from the Git tag, or switch to Swift Package Manager.

```ruby
pod 'Font-Awesome-Swift',
    :git => 'https://github.com/Vaberer/Font-Awesome-Swift.git',
    :tag => '2.0.0'
```

With CocoaPods the module is `Font_Awesome_Swift`.

## Icons

Each style is an enum. A case is the Font Awesome name in camelCase, its raw value is the original name.
An `FA.Icon` is an icon in one style, and every API takes one.

| Font Awesome | Swift |
|---|---|
| `fa-solid fa-house` | `.solid(.house)` |
| `fa-regular fa-star` | `.regular(.star)` |
| `fa-brands fa-github` | `.brands(.github)` |
| `fa-solid fa-arrow-right` | `.solid(.arrowRight)` |
| `fa-brands fa-500px` | `.brands(.fiveHundredPx)` (names that start with a digit are spelled out) |

```swift
let icon: FA.Icon = .solid(.house)
icon.label                              // "House", the VoiceOver label
FA.Icon(name: "home")                   // from a string, aliases work: solid house
FA.Icon(name: "star", style: .regular)
FA.Icon.all                             // every free icon
```

Find icons on [fontawesome.com](https://fontawesome.com/search?ic=free) or in the [example app](#example-app).

## SwiftUI

An icon is text, so it takes the foreground style and scales with Dynamic Type.

```swift
Text(fa: .solid(.house))
Text(fa: .brands(.github), size: 28)
    .foregroundStyle(.purple)

// Inside text, also localized
Text("Follow me on \(fa: .brands(.github))")

Label("Settings", fa: .solid(.gear))

// Size and color for a group of icons
HStack {
    FAIconView(.solid(.bolt))
    FAIconView(.solid(.leaf))
}
.faIcon(size: 30, relativeTo: .title, color: .green)

// Where an Image is required: a template image
Image(fa: .solid(.star), size: 28)

// The font itself
Font.fontAwesome(.solid, size: 20)
```

## UIKit

```swift
imageView.image = UIImage(icon: .solid(.bell), size: CGSize(width: 24, height: 24))

label.faIcon = .brands(.github)
label.setFAText(prefixText: "Follow me on ", icon: .brands(.github), postfixText: "", size: 17)

button.setFAIcon(icon: .solid(.gear), iconSize: 22, forState: .normal)
barButtonItem.faIcon = .solid(.bars)
tabBarItem.setFAIcon(icon: .solid(.house))
```

<details>
<summary><b>UIImage</b>: colors, tint, shadow, stacked icons</summary>

```swift
UIImage(icon: .solid(.bell), size: CGSize(width: 35, height: 35), textColor: .red, backgroundColor: .black)

// Follows tintColor
UIImage(icon: .solid(.bell), size: CGSize(width: 24, height: 24)).withRenderingMode(.alwaysTemplate)

// Shadow: the icon shrinks so the shadow fits
let shadow = NSShadow()
shadow.shadowOffset = CGSize(width: 0, height: 2)
shadow.shadowBlurRadius = 3
UIImage(icon: .solid(.star), size: CGSize(width: 40, height: 40), textColor: .systemYellow, shadow: shadow)

// Stacked icons: a bigger background, or a smaller one with bgLarge: false
UIImage(bgIcon: .regular(.square), bgTextColor: .white, topIcon: .brands(.twitter), topTextColor: .white, bgLarge: true)
UIImage(bgIcon: .solid(.camera), bgTextColor: .black, topIcon: .solid(.ban), topTextColor: .red, bgLarge: false)
```
</details>

<details>
<summary><b>UILabel</b> and <b>UIButton</b>: icon, text with icon, colors</summary>

```swift
label.faIcon = .brands(.github)
label.faIcon = nil                                   // remove the icon
label.setFAIcon(icon: .brands(.github), iconSize: 35)

// Text with an icon. A bigger icon is centered on the text, and it can have its own color.
label.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!",
                size: 17, iconSize: 25, iconColor: .systemBlue)
label.setFAColor(color: .red)

button.setFAIcon(icon: .brands(.github), forState: .normal)
button.setFAIcon(icon: .brands(.github), iconSize: 35, forState: .normal)
button.setFAIcon(icon: nil, forState: .normal)        // remove the icon
button.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!",
                 size: 17, forState: .normal, iconSize: 22, iconColor: .systemBlue)
button.setFATitleColor(color: .red, forState: .normal)
```
</details>

<details>
<summary><b>Bars</b>: UIBarButtonItem, UITabBarItem, UISegmentedControl, navigation title</summary>

```swift
barButtonItem.faIcon = .solid(.bars)                 // template image, follows tintColor
barButtonItem.setFAIcon(icon: .solid(.bars), iconSize: 28)

tabBarItem.setFAIcon(icon: .solid(.house))           // template images, follow the tab bar colors
tabBarItem.setFAIcon(icon: .solid(.house), textColor: .gray, selectedTextColor: .systemBlue)

segmentedControl.setFAIcon(icon: .brands(.apple), forSegmentAtIndex: 0)

viewController.faTitle = .brands(.github)            // icon as the navigation bar title
```
</details>

<details>
<summary><b>Controls</b>: UITextField, UIImageView, UIStepper, UISlider</summary>

```swift
textField.setLeftViewFAIcon(icon: .solid(.magnifyingGlass))
textField.setRightViewFAIcon(icon: .solid(.xmark), rightViewMode: .whileEditing, textColor: .gray)

imageView.setFAIconWithName(icon: .brands(.github), textColor: .label)

stepper.setFAIncrementImage(icon: .solid(.plus))
stepper.setFADecrementImage(icon: .solid(.minus))

slider.setFAMinimumValueImage(icon: .solid(.volumeLow))
slider.setFAMaximumValueImage(icon: .solid(.volumeHigh))
```
</details>

## AppKit

```swift
NSImage(icon: .brands(.github), size: CGSize(width: 16, height: 16))                 // template image
NSImage(icon: .solid(.heart), size: CGSize(width: 32, height: 32), textColor: .systemRed)

button.setFAIcon(icon: .solid(.gear))
imageView.setFAIcon(icon: .solid(.house))
textField.setFAText(prefixText: "Star ", icon: .regular(.star), postfixText: "", iconColor: .systemOrange)

NSFont.fontAwesome(.solid, size: 20)
```

On macOS the SwiftUI API works the same.

## Example app

[`Example/`](Example) is a SwiftUI app with a searchable gallery of every icon (tap one for its code)
and the examples from this README. Open `Example/FontAwesomeExample.xcodeproj` and run it.

## Migrating from 1.x

> [!TIP]
> 1.x code keeps compiling. Each deprecation warning names the replacement.

<details>
<summary><b>The most common changes</b></summary>

| 1.x | 2.0 |
|---|---|
| `FAType.FAHome` | `.solid(.house)` |
| `FAType.FAStarO` (outline) | `.regular(.star)` |
| `FAType.FAGithub` | `.brands(.github)` |
| `label.FAIcon = …` | `label.faIcon = …` |
| `viewController.FATitle = …` | `viewController.faTitle = …` |
| `pod 'Font-Awesome-Swift', '~> 1.7'` | Swift Package Manager, or CocoaPods from the Git tag |

Outline icons (`…O`) moved to the **regular** style, logos to **brands**. Full guide: [MIGRATION.md](MIGRATION.md).
</details>

## Updating Font Awesome

The icon enums and the fonts are generated, never edited by hand:

```bash
tools/update-fontawesome.sh          # latest release
tools/update-fontawesome.sh 7.3.1    # a given version
```

The script downloads Font Awesome Free with the GitHub CLI, copies the fonts and the license and regenerates
[`Sources/FontAwesomeSwift/Generated`](Sources/FontAwesomeSwift/Generated). CI checks that they match.

## Contributing

Issues and pull requests are welcome. Run the tests with `swift test` (macOS) or
`xcodebuild test -scheme Font-Awesome-Swift -destination 'platform=iOS Simulator,name=iPhone 17'`.
Changes to the icon list go into [`tools/generate.py`](tools/generate.py), not into the generated files.
The README images are rendered with SwiftUI by [`tools/ReadmeImages`](tools/ReadmeImages):
`swift run --package-path tools/ReadmeImages ReadmeImages resources`.
See [CHANGELOG.md](CHANGELOG.md) for the release history.

## License

- **Font-Awesome-Swift** (the Swift code): [MIT](LICENSE), © 2015–2026 Patrik Vaberer.
- **Font Awesome Free** by [Fonticons, Inc.](https://fontawesome.com), bundled unmodified:
  fonts under [SIL OFL 1.1](https://openfontlicense.org), icons under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  The full text is in [`LICENSE-FontAwesome.txt`](Sources/FontAwesomeSwift/Resources/LICENSE-FontAwesome.txt) and ships with the package.

If your app shows the icons, credit Font Awesome, for example “Icons by Font Awesome (fontawesome.com), CC BY 4.0”
on an acknowledgements screen.

Font Awesome is a trademark of Fonticons, Inc. This project is not affiliated with or endorsed by Fonticons.
Brand icons are trademarks of their owners: use them only to refer to the company, product or service they represent.

## Author

Made by [Patrik Vaberer](https://www.linkedin.com/in/vaberer). Version 2.0 was modernized with
[Claude Code](https://claude.com/claude-code).

If the library saves you time, a ⭐ helps others find it.
