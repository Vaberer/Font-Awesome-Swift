#if canImport(SwiftUI)
import SwiftUI

extension Font {
    /// The Font Awesome font of a style. It scales with Dynamic Type relative to `textStyle`.
    public static func fontAwesome(_ style: FA.Style, size: CGFloat, relativeTo textStyle: Font.TextStyle = .body) -> Font {
        FA.registerFonts()
        return .custom(style.fontName, size: size, relativeTo: textStyle)
    }
}

extension Text {
    /// The icon as text. It takes the foreground style and scales with Dynamic Type.
    ///
    /// ```swift
    /// Text(fa: .solid(.house))
    ///     .foregroundStyle(.tint)
    /// ```
    ///
    /// - Parameters:
    ///   - size: point size at the default Dynamic Type size.
    ///   - textStyle: the text style the size scales with.
    public init(fa icon: FA.Icon, size: CGFloat = 17, relativeTo textStyle: Font.TextStyle = .body) {
        self = Text(verbatim: icon.text)
            .font(.fontAwesome(icon.style, size: size, relativeTo: textStyle))
            .accessibilityLabel(Text(verbatim: icon.label))
    }
}

extension LocalizedStringKey.StringInterpolation {
    /// An icon inside localized text: `Text("Follow me on \(fa: .brands(.github))")`.
    ///
    /// - Parameter size: point size of the icon; 17 pt (body) when `nil`.
    public mutating func appendInterpolation(fa icon: FA.Icon, size: CGFloat? = nil) {
        appendInterpolation(Text(fa: icon, size: size ?? 17))
    }
}

extension Image {
    /// The icon as a template image of `size` points. Color it with `.foregroundStyle(_:)`.
    ///
    /// Prefer ``SwiftUI/Text/init(fa:size:relativeTo:)`` or ``FAIconView`` for icons next to text:
    /// they follow Dynamic Type. Use the image where an `Image` is required.
    public init(fa icon: FA.Icon, size: CGFloat = 24, scale: CGFloat = 3) {
        let points = CGSize(width: size, height: size)
        if let cgImage = icon.cgImage(size: points, color: CGColor(gray: 0, alpha: 1), scale: scale) {
            self = Image(decorative: cgImage, scale: scale).renderingMode(.template)
        } else {
            self = Image(systemName: "questionmark.square.dashed")
        }
    }
}

extension Label where Title == Text, Icon == Text {
    /// A label with a Font Awesome icon: `Label("Home", fa: .solid(.house))`.
    public init(_ title: LocalizedStringKey, fa icon: FA.Icon) {
        self.init { Text(title) } icon: { Text(fa: icon) }
    }

    /// A label with a Font Awesome icon and a title that is not localized.
    @_disfavoredOverload
    public init<S: StringProtocol>(_ title: S, fa icon: FA.Icon) {
        self.init { Text(title) } icon: { Text(fa: icon) }
    }
}

/// A Font Awesome icon that takes its size and color from the environment.
///
/// ```swift
/// HStack {
///     FAIconView(.brands(.github))
///     FAIconView(.solid(.star))
/// }
/// .faIcon(size: 28, color: .orange)
/// ```
public struct FAIconView: View {
    private let icon: FA.Icon
    @Environment(\.faIconSize) private var size
    @Environment(\.faIconTextStyle) private var textStyle

    public init(_ icon: FA.Icon) {
        self.icon = icon
    }

    public var body: some View {
        Text(fa: icon, size: size, relativeTo: textStyle)
    }
}

extension View {
    /// Sets the size (and optionally the color) of ``FAIconView``s inside this view.
    ///
    /// - Parameters:
    ///   - size: point size at the default Dynamic Type size.
    ///   - textStyle: the text style the size scales with.
    ///   - color: foreground style of the icons; unchanged when `nil`.
    public func faIcon(size: CGFloat, relativeTo textStyle: Font.TextStyle = .body, color: Color? = nil) -> some View {
        modifier(FAIconModifier(size: size, textStyle: textStyle, color: color))
    }
}

private struct FAIconModifier: ViewModifier {
    let size: CGFloat
    let textStyle: Font.TextStyle
    let color: Color?

    func body(content: Content) -> some View {
        let sized = content
            .environment(\.faIconSize, size)
            .environment(\.faIconTextStyle, textStyle)
        if let color {
            sized.foregroundStyle(color)
        } else {
            sized
        }
    }
}

private struct FAIconSizeKey: EnvironmentKey {
    static let defaultValue: CGFloat = 17
}

private struct FAIconTextStyleKey: EnvironmentKey {
    static let defaultValue: Font.TextStyle = .body
}

extension EnvironmentValues {
    /// Point size of ``FAIconView``s. Set it with ``SwiftUI/View/faIcon(size:relativeTo:color:)``.
    public var faIconSize: CGFloat {
        get { self[FAIconSizeKey.self] }
        set { self[FAIconSizeKey.self] = newValue }
    }

    /// Text style the ``FAIconView`` size scales with.
    public var faIconTextStyle: Font.TextStyle {
        get { self[FAIconTextStyleKey.self] }
        set { self[FAIconTextStyleKey.self] = newValue }
    }
}
#endif
