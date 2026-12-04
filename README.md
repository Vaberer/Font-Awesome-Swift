# Font Awesome Swift

[![CI](https://github.com/Vaberer/Font-Awesome-Swift/actions/workflows/ci.yml/badge.svg)](https://github.com/Vaberer/Font-Awesome-Swift/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-orange.svg)
![Platforms](https://img.shields.io/badge/platforms-iOS%2015%20%7C%20macOS%2012%20%7C%20tvOS%2015%20%7C%20visionOS-blue.svg)
![SPM](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)
![CocoaPods](https://img.shields.io/badge/CocoaPods-2.0.0-brightgreen.svg)

Font Awesome 7 icons for SwiftUI and UIKit: 2,163 free icons in three styles (solid, regular, brands),
type-safe and autocompleted, in Swift 6 with strict concurrency.

```swift
Text(fa: .brands(.github))
Label("Settings", fa: .solid(.gear))
Text("Made with \(fa: .solid(.heart)) in Swift")
```

<p align="center">
  <img width="550" src="resources/swiftui-demo.png" alt="Font Awesome icons rendered with SwiftUI"/>
</p>

## What's new in 2.0

- **Font Awesome 7.3.1 Free** instead of 4.7: solid, regular and brands.
- **SwiftUI**: `Text(fa:)`, `Image(fa:)`, `Label(_:fa:)`, `FAIconView` and icons inside localized text.
- **AppKit** for macOS: `NSImage(icon:size:)`, `NSFont.fontAwesome`, `NSButton`, `NSImageView`, `NSTextField`.
- **Swift 6**, strict concurrency, iOS 15+, also macOS 12+, tvOS 15+ and visionOS.
- **Swift Package Manager**, and still CocoaPods.
- **Generated icon list**: one enum per style, names as on [fontawesome.com](https://fontawesome.com/search?ic=free),
  generated from the official metadata by [`tools/generate.py`](tools/generate.py).
- The **UIKit extensions** from 1.x are still here (`setFAIcon`, `setFAText`, …), and the 1.x `FAType` names
  still compile with deprecation warnings that point to the new names. See [MIGRATION.md](MIGRATION.md).
- Icons have **accessibility labels**, scale with **Dynamic Type** and follow `tintColor` / `foregroundStyle`.

## Requirements

- Xcode 16 or newer (Swift 6). Tested with Xcode 27.2.
- iOS 15, macOS 12, tvOS 15 or visionOS 1. The UIKit extensions are available where UIKit is, the AppKit ones on macOS.

## Installation

### Swift Package Manager

In Xcode: **File › Add Package Dependencies…** and enter `https://github.com/Vaberer/Font-Awesome-Swift`.

Or in `Package.swift`:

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

```swift
import FontAwesomeSwift
```

### CocoaPods

```ruby
pod 'Font-Awesome-Swift', '~> 2.0'
```

```swift
import Font_Awesome_Swift
```

The CocoaPods trunk announced that it will
[stop accepting new versions](https://blog.cocoapods.org/CocoaPods-Specs-Repo/). Until it does, new versions are
published there too. After that, Swift Package Manager is the way to get updates, or point CocoaPods to the
repository: `pod 'Font-Awesome-Swift', :git => 'https://github.com/Vaberer/Font-Awesome-Swift.git', :tag => '2.0.0'`.

The fonts are registered automatically the first time you use an icon. There is nothing to add to `Info.plist`.

## Icons

Every style is an enum. The case is the Font Awesome name in camelCase, the raw value is the original name:

```swift
FA.Solid.arrowRight        // "arrow-right"
FA.Regular.star            // "star"
FA.Brands.github           // "github"
FA.Brands.fortyTwoGroup    // "42-group" (names that start with a digit are spelled out)
```

The APIs take an `FA.Icon`, an icon in one style:

```swift
let icon: FA.Icon = .solid(.house)
icon.name      // "house"
icon.label     // "House", used as the accessibility label
icon.text      // the glyph, draw it with Font.fontAwesome(icon.style, ...)

FA.Icon(name: "home")                    // aliases work: solid house
FA.Icon(name: "star", style: .regular)   // from a string, for example from a server
FA.Icon.all                              // every free icon
```

Browse the icons on [fontawesome.com/search?ic=free](https://fontawesome.com/search?ic=free) or run the example app.

## SwiftUI

```swift
// An icon is text: it takes the foreground style and scales with Dynamic Type.
Text(fa: .solid(.house))
Text(fa: .brands(.github), size: 28)
    .foregroundStyle(.purple)

// Inside text, also localized
Text("Follow me on \(fa: .brands(.github))")

// Label
Label("Settings", fa: .solid(.gear))

// Size and color for a group of icons
HStack {
    FAIconView(.solid(.bolt))
    FAIconView(.solid(.leaf))
}
.faIcon(size: 30, relativeTo: .title, color: .green)

// Where an Image is required (template image, color it with foregroundStyle)
Image(fa: .brands(.swift), size: 28)

// The font itself
Text("\u{f015}").font(.fontAwesome(.solid, size: 20))
```

## UIKit

### UIImage

```swift
UIImage(icon: .brands(.twitter), size: CGSize(width: 35, height: 35))

// Colors
UIImage(icon: .brands(.twitter), size: CGSize(width: 35, height: 35), textColor: .red, backgroundColor: .black)

// Following tintColor
UIImage(icon: .solid(.bell), size: CGSize(width: 24, height: 24)).withRenderingMode(.alwaysTemplate)

// With a shadow (the icon shrinks so the shadow fits)
let shadow = NSShadow()
shadow.shadowOffset = CGSize(width: 0, height: 2)
shadow.shadowBlurRadius = 3
UIImage(icon: .solid(.star), size: CGSize(width: 40, height: 40), textColor: .systemYellow, shadow: shadow)

// Stacked icons: a bigger background, or a smaller one with bgLarge: false
UIImage(bgIcon: .regular(.square), bgTextColor: .white, topIcon: .brands(.twitter), topTextColor: .white, bgLarge: true)
UIImage(bgIcon: .solid(.camera), bgTextColor: .black, topIcon: .solid(.ban), topTextColor: .red, bgLarge: false)
```

### UILabel

```swift
label.faIcon = .brands(.github)
label.faIcon = nil   // remove the icon

label.setFAIcon(icon: .brands(.github), iconSize: 35)

label.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!", size: 17)

// Bigger icon in another color, centered on the text
label.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!",
                size: 17, iconSize: 25, iconColor: .systemBlue)

label.setFAColor(color: .red)
```

### UIButton

```swift
button.setFAIcon(icon: .brands(.github), forState: .normal)
button.setFAIcon(icon: .brands(.github), iconSize: 35, forState: .normal)
button.setFAIcon(icon: nil, forState: .normal)        // remove the icon
button.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!",
                 size: 17, forState: .normal, iconSize: 22, iconColor: .systemBlue)
button.setFATitleColor(color: .red, forState: .normal)
```

### UIBarButtonItem, UITabBarItem, UISegmentedControl

```swift
barButtonItem.faIcon = .solid(.bars)               // template image, follows tintColor
barButtonItem.setFAIcon(icon: .solid(.bars), iconSize: 28)

tabBarItem.setFAIcon(icon: .solid(.house))          // template images, follow the tab bar colors
tabBarItem.setFAIcon(icon: .solid(.house), textColor: .gray, selectedTextColor: .systemBlue)

segmentedControl.setFAIcon(icon: .brands(.apple), forSegmentAtIndex: 0)
```

### UITextField, UIImageView, UIStepper, UISlider, UIViewController

```swift
textField.setLeftViewFAIcon(icon: .solid(.magnifyingGlass))
textField.setRightViewFAIcon(icon: .solid(.xmark), rightViewMode: .whileEditing, textColor: .gray)

imageView.setFAIconWithName(icon: .brands(.github), textColor: .label)

stepper.setFAIncrementImage(icon: .solid(.plus))
stepper.setFADecrementImage(icon: .solid(.minus))

slider.setFAMinimumValueImage(icon: .solid(.volumeLow))
slider.setFAMaximumValueImage(icon: .solid(.volumeHigh))

viewController.faTitle = .brands(.github)          // icon as the navigation bar title
```

## AppKit (macOS)

```swift
NSImage(icon: .brands(.github), size: CGSize(width: 16, height: 16))                 // template image
NSImage(icon: .solid(.heart), size: CGSize(width: 32, height: 32), textColor: .systemRed)

button.setFAIcon(icon: .solid(.gear))
imageView.setFAIcon(icon: .solid(.house))
textField.setFAText(prefixText: "Star ", icon: .regular(.star), postfixText: "", iconColor: .systemOrange)

NSFont.fontAwesome(.solid, size: 20)
```

In SwiftUI on macOS everything from the SwiftUI section works the same.

## Example app

[`Example/`](Example) is a SwiftUI app with a searchable gallery of all icons (tap one for the code) and the
examples above. Open `Example/FontAwesomeExample.xcodeproj` and run it. The project is generated with
[XcodeGen](https://github.com/yonaskolb/XcodeGen) from `Example/project.yml`.

## Updating Font Awesome

The icon enums and fonts are generated, never edited by hand:

```bash
tools/update-fontawesome.sh          # latest release
tools/update-fontawesome.sh 7.3.1    # a given version
```

The script downloads the Font Awesome Free desktop release with the GitHub CLI, copies the fonts and the license,
and regenerates `Sources/FontAwesomeSwift/Generated`. CI checks that the generated code matches the bundled version.

## Migrating from 1.x

1.x code keeps compiling: `FAType` and the old methods are still there, deprecated, and map the Font Awesome 4.7
names to Font Awesome 7 (`.FAHome` → `.solid(.house)`). Fix the warnings one by one, or read [MIGRATION.md](MIGRATION.md).

## Licenses

- **Font-Awesome-Swift** (the Swift code): [MIT](LICENSE), © 2015–2026 Patrik Vaberer.
- **Font Awesome Free** by [Fonticons, Inc.](https://fontawesome.com), bundled unmodified:
  - fonts: [SIL OFL 1.1](https://scripts.sil.org/OFL),
  - icons: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/),
  - full text in [`LICENSE-FontAwesome.txt`](Sources/FontAwesomeSwift/Resources/LICENSE-FontAwesome.txt),
    also included in the package and the pod.

Font Awesome is a trademark of Fonticons, Inc. This project is not affiliated with or endorsed by Fonticons.
Brand icons are trademarks of their owners: use them only to refer to the company, product or service they represent.

If you show Font Awesome icons in your app, the license is bundled with the fonts. Font Awesome asks for a credit,
for example “Icons by Font Awesome (fontawesome.com), CC BY 4.0” on your app's acknowledgements screen.

## Author

Patrik Vaberer · [LinkedIn](https://www.linkedin.com/in/vaberer) · [GitHub](https://github.com/Vaberer)

Version 2.0 was modernized with the help of [Claude Code](https://claude.com/claude-code).
If this library saves you time, a ★ helps others find it.
