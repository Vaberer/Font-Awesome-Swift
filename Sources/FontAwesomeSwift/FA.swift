import CoreGraphics
import CoreText
import Foundation

/// Namespace for Font Awesome icons, styles and fonts.
///
/// ```swift
/// let house: FA.Icon = .solid(.house)
/// let github: FA.Icon = .brands(.github)
/// ```
public enum FA {

    /// A Font Awesome Free style. Each style is a separate font.
    public enum Style: String, CaseIterable, Sendable {
        case solid
        case regular
        case brands

        /// PostScript name of the bundled font.
        public var fontName: String {
            switch self {
            case .solid: "FontAwesome7Free-Solid"
            case .regular: "FontAwesome7Free-Regular"
            case .brands: "FontAwesome7Brands-Regular"
            }
        }

        /// File name of the bundled font, without extension.
        var fileName: String {
            switch self {
            case .solid: "fa-solid-900"
            case .regular: "fa-regular-400"
            case .brands: "fa-brands-400"
            }
        }
    }

    /// One icon in one style.
    public struct Icon: Hashable, Sendable, CustomStringConvertible {
        /// The style (font) the icon is drawn with.
        public let style: Style
        /// The Font Awesome name, for example `"arrow-right"`.
        public let name: String
        /// The code point of the glyph in the font of ``style``.
        public let unicode: UInt32
        /// The English label from Font Awesome, used as the accessibility label.
        public let label: String

        public init<T: FAIconSet>(_ icon: T) {
            style = T.style
            name = icon.rawValue
            unicode = icon.unicode
            label = icon.label
        }

        /// Looks an icon up by its Font Awesome name or an alias (`"home"` finds `"house"`).
        ///
        /// Without a style the first style that has the icon wins, in the order solid, regular, brands.
        public init?(name: String, style: Style? = nil) {
            let name = FA.aliases[name] ?? name
            for candidate in style.map({ [$0] }) ?? Style.allCases {
                let found: Icon? = switch candidate {
                case .solid: Solid(rawValue: name).map(Icon.init)
                case .regular: Regular(rawValue: name).map(Icon.init)
                case .brands: Brands(rawValue: name).map(Icon.init)
                }
                if let found {
                    self = found
                    return
                }
            }
            return nil
        }

        public static func solid(_ icon: Solid) -> Icon { Icon(icon) }
        public static func regular(_ icon: Regular) -> Icon { Icon(icon) }
        public static func brands(_ icon: Brands) -> Icon { Icon(icon) }

        /// The glyph as a one character string. Draw it with ``FA/Style/fontName``.
        public var text: String { String(Character(Unicode.Scalar(unicode)!)) }

        /// All free icons in all styles.
        public static var all: [Icon] {
            Solid.allCases.map(Icon.init) + Regular.allCases.map(Icon.init) + Brands.allCases.map(Icon.init)
        }

        public var description: String { "\(style.rawValue):\(name)" }

        public static func == (lhs: Icon, rhs: Icon) -> Bool {
            lhs.style == rhs.style && lhs.name == rhs.name
        }

        public func hash(into hasher: inout Hasher) {
            hasher.combine(style)
            hasher.combine(name)
        }
    }

    /// Registers the bundled fonts for this process. Safe to call many times and from any thread.
    ///
    /// Every API of this package calls it for you. Call it yourself only if you use the fonts by name,
    /// for example in a storyboard or with `UIFont(name:size:)`.
    public static func registerFonts() {
        _ = FontRegistration.done
    }

    /// A CoreText font of the given style. Registers the fonts first.
    public static func ctFont(_ style: Style, size: CGFloat) -> CTFont {
        registerFonts()
        return CTFontCreateWithName(style.fontName as CFString, size, nil)
    }
}

/// An enum of icons in one style: ``FA/Solid``, ``FA/Regular`` or ``FA/Brands``.
public protocol FAIconSet: RawRepresentable, CaseIterable, Hashable, Sendable where RawValue == String {
    static var style: FA.Style { get }
    var unicode: UInt32 { get }
    var label: String { get }
}

extension FAIconSet {
    /// The icon as ``FA/Icon``.
    public var icon: FA.Icon { FA.Icon(self) }
}

private enum FontRegistration {
    /// Static lets are initialized once, lazily and thread safely.
    static let done: Void = {
        for style in FA.Style.allCases {
            guard let url = FontBundle.url(forResource: style.fileName, withExtension: "otf") else {
                assertionFailure("Font-Awesome-Swift: \(style.fileName).otf is missing from the bundle.")
                continue
            }
            var error: Unmanaged<CFError>?
            if !CTFontManagerRegisterFontsForURL(url as CFURL, .process, &error) {
                // Already registered (for example by the app's Info.plist) is fine.
                let code = error.map { CFErrorGetCode($0.takeRetainedValue()) }
                if code != CTFontManagerError.alreadyRegistered.rawValue {
                    assertionFailure("Font-Awesome-Swift: cannot register \(style.fileName).otf (error \(code ?? 0)).")
                }
            }
        }
    }()
}

enum FontBundle {
    static func url(forResource name: String, withExtension ext: String) -> URL? {
        #if SWIFT_PACKAGE
        return Bundle.module.url(forResource: name, withExtension: ext)
        #else
        // CocoaPods puts the fonts in a resource bundle next to the framework.
        let framework = Bundle(for: Token.self)
        if let bundleURL = framework.url(forResource: "FontAwesomeSwift", withExtension: "bundle"),
           let bundle = Bundle(url: bundleURL),
           let url = bundle.url(forResource: name, withExtension: ext) {
            return url
        }
        return framework.url(forResource: name, withExtension: ext)
        #endif
    }

    #if !SWIFT_PACKAGE
    private final class Token {}
    #endif
}
