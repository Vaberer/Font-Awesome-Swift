#if os(macOS)
import AppKit

// AppKit counterparts of the UIKit extensions (#22).

extension NSFont {
    /// The Font Awesome font of a style. Registers the bundled fonts first.
    public static func fontAwesome(_ style: FA.Style, size: CGFloat) -> NSFont {
        FA.registerFonts()
        guard let font = NSFont(name: style.fontName, size: size) else {
            assertionFailure("Font-Awesome-Swift: font \(style.fontName) is not available.")
            return .systemFont(ofSize: size)
        }
        return font
    }
}

extension NSImage {
    /// An image of the icon, centered and as large as fits in `size`.
    ///
    /// - Parameters:
    ///   - textColor: glyph color. With `nil` the image is a template that AppKit tints
    ///     (toolbar items, buttons, `contentTintColor`).
    ///   - backgroundColor: fills the whole image when set.
    public convenience init(icon: FA.Icon, size: CGSize, textColor: NSColor? = nil, backgroundColor: NSColor? = nil) {
        self.init(size: size, flipped: false) { rect in
            guard let context = NSGraphicsContext.current?.cgContext else { return false }
            if let backgroundColor {
                backgroundColor.setFill()
                rect.fill()
            }
            icon.draw(in: context, rect: rect, color: (textColor ?? .black).cgColor, flipped: false)
            return true
        }
        isTemplate = textColor == nil
        accessibilityDescription = icon.label
    }
}

extension NSAttributedString {
    /// Text with an icon in the middle: `prefix`, icon, `postfix`. The icon is centered on the text.
    public static func fa(
        prefix: String = "",
        icon: FA.Icon?,
        postfix: String = "",
        textFont: NSFont,
        iconSize: CGFloat? = nil,
        color: NSColor? = nil,
        iconColor: NSColor? = nil
    ) -> NSAttributedString {
        var textAttributes: [NSAttributedString.Key: Any] = [.font: textFont]
        if let color { textAttributes[.foregroundColor] = color }
        let result = NSMutableAttributedString(string: prefix, attributes: textAttributes)
        if let icon {
            var iconAttributes = textAttributes
            let iconFont = NSFont.fontAwesome(icon.style, size: iconSize ?? textFont.pointSize)
            iconAttributes[.font] = iconFont
            if let iconColor = iconColor ?? color { iconAttributes[.foregroundColor] = iconColor }
            if !(prefix + postfix).isEmpty {
                iconAttributes[.baselineOffset] = textFont.capHeight / 2 - (iconFont.ascender + iconFont.descender) / 2
            }
            result.append(NSAttributedString(string: icon.text, attributes: iconAttributes))
        }
        result.append(NSAttributedString(string: postfix, attributes: textAttributes))
        return result
    }
}

extension NSImageView {
    /// Shows the icon as a template image in the view's size (or `size`), tinted by `contentTintColor`.
    public func setFAIcon(icon: FA.Icon?, size: CGSize? = nil) {
        image = icon.map { NSImage(icon: $0, size: size ?? bounds.size) }
    }
}

extension NSButton {
    /// Shows the icon as the button's template image. `nil` removes it.
    public func setFAIcon(icon: FA.Icon?, iconSize: CGFloat = 16) {
        image = icon.map { NSImage(icon: $0, size: CGSize(width: iconSize, height: iconSize)) }
        setAccessibilityLabel(icon?.label)
    }
}

extension NSTextField {
    /// Text with an icon: `prefixText`, icon, `postfixText`, in the field's font.
    public func setFAText(prefixText: String, icon: FA.Icon?, postfixText: String, size: CGFloat? = nil,
                          iconSize: CGFloat? = nil, iconColor: NSColor? = nil) {
        var base = font ?? .systemFont(ofSize: NSFont.systemFontSize)
        if let size { base = NSFont(descriptor: base.fontDescriptor, size: size) ?? base }
        attributedStringValue = .fa(prefix: prefixText, icon: icon, postfix: postfixText, textFont: base,
                                    iconSize: iconSize ?? size, iconColor: iconColor)
    }
}
#endif
