# Migrating from 1.x to 2.0

2.0 replaces Font Awesome 4.7 with Font Awesome 7 Free and the single `FAType` enum with one enum per style.
Your 1.x code still compiles: every old type and method is still there, deprecated, and forwards to the new API.
Fix the deprecation warnings at your own pace.

## 1. Install

- **Swift Package Manager**: add `https://github.com/Vaberer/Font-Awesome-Swift` from `2.0.0` and `import FontAwesomeSwift`.
- **CocoaPods**: the trunk is read-only and ends at 1.7.2. Use
  `pod 'Font-Awesome-Swift', :git => 'https://github.com/Vaberer/Font-Awesome-Swift.git', :tag => '2.0.0'`;
  the import stays `import Font_Awesome_Swift`.
- Remove `FontAwesome.ttf` from your target and from `UIAppFonts` in `Info.plist` if you installed 1.x by hand.
  2.0 registers its fonts itself.
- Minimum versions: iOS 15 and Swift 6 (Xcode 16).

## 2. Icons: `FAType` → `FA.Icon`

| 1.x | 2.0 |
|---|---|
| `FAType.FAHome` | `.solid(.house)` |
| `FAType.FAStarO` (outline) | `.regular(.star)` |
| `FAType.FAGithub` | `.brands(.github)` |
| `FAType.FATwitterSquare` | `.brands(.squareTwitter)` |
| `FAType.FATimes`, `.FAClose`, `.FARemove` | `.solid(.xmark)` |
| `FAType.FASearch` | `.solid(.magnifyingGlass)` |
| `FAType.withLookupKey("home")` | `FA.Icon(name: "home")` |
| `icon.text` | `icon.text` (not optional any more) |

- Names follow Font Awesome 7 in camelCase. Outline icons (`…O`) are in the **regular** style, logos in **brands**.
- To find the new name of an old icon, use the deprecated mapping:
  `FAType.FAHome.icon` → `solid:house`. Font Awesome publishes the full list in its
  [upgrade guide](https://docs.fontawesome.com/web/setup/upgrade/).
- 2 icons of 4.7 have no free equivalent in Font Awesome 7: `meanpath` and `tripadvisor`. Their cases are unavailable.

## 3. Renamed members

| 1.x | 2.0 |
|---|---|
| `label.FAIcon = .FAGithub` | `label.faIcon = .brands(.github)` |
| `barButtonItem.FAIcon = …` | `barButtonItem.faIcon = …` |
| `viewController.FATitle = …` | `viewController.faTitle = …` |
| `UIControlState`, `UIImageOrientation`, `UITextFieldViewMode` | `UIControl.State`, `UIImage.Orientation`, `UITextField.ViewMode` |
| `orientation: .down` meaning “keep the original” | `orientation: .up` (the default) |

All methods keep their names: `setFAIcon`, `setFAText`, `setFAColor`, `setFATitleColor`, `setFAIconWithName`,
`setLeftViewFAIcon`, `setRightViewFAIcon`, `setFABackgroundImage`, `setFAIncrementImage`, `setFADecrementImage`,
`setFAMinimumValueImage`, `setFAMaximumValueImage`. They take `FA.Icon` instead of `FAType`.

## 4. Changed behavior

- **Icon size** is now the size of the whole icon box, centered like on the web. Some icons can look a bit
  bigger or smaller than with 1.x at the same size.
- **`setFAText(…, size:, iconSize:)`**: `size` sets the text size and the icon size, `iconSize` only the icon.
  In 1.x `size` changed only the icon in some cases (#65). New: `iconColor:` for an icon in another color than the
  text (#71), and the icon is centered vertically on the text when the sizes differ (#27).
- **`UIBarButtonItem.faIcon` and `setFAIcon(icon:iconSize:)`** set a template `image` that follows `tintColor`,
  instead of a title in the icon font. `setFAText` still uses the title.
- **`UISegmentedControl.setFAIcon`** sets the segment's image instead of changing the font of all segments,
  so text segments and icon segments can be mixed.
- **`UITabBarItem.setFAIcon`** without colors creates template images that follow the tab bar's tint colors.
  Pass `textColor` / `selectedTextColor` for the 1.x behavior (original colors).
- **Stepper and slider images** are templates and follow `tintColor` (#99).
- `faIcon = nil` and `button.setFAIcon(icon: nil, forState:)` remove the icon (#74).
- New: `UIImage(icon:size:…, shadow:)` draws a shadow (#94), and AppKit extensions for macOS (#22).
- Icons set by the extensions get an accessibility label (`"House"`, `"Github"`, …, the labels from Font Awesome).

## 5. SwiftUI (new)

```swift
Text(fa: .solid(.house))
Text("Follow me on \(fa: .brands(.github))")
Label("Settings", fa: .solid(.gear))
Image(fa: .brands(.swift), size: 28)
FAIconView(.solid(.bolt)).faIcon(size: 30, color: .green)
```

See the [README](README.md#swiftui) for more.
