#if canImport(UIKit)
import UIKit

// MARK: - Font and image

extension UIFont {
    /// The Font Awesome font of a style. Registers the bundled fonts first.
    public static func fontAwesome(_ style: FA.Style, size: CGFloat) -> UIFont {
        FA.registerFonts()
        guard let font = UIFont(name: style.fontName, size: size) else {
            assertionFailure("Font-Awesome-Swift: font \(style.fontName) is not available.")
            return .systemFont(ofSize: size)
        }
        return font
    }
}

extension UIImage {

    /// An image of the icon, centered and as large as fits in `size`.
    ///
    /// For an image that follows `tintColor`, call `.withRenderingMode(.alwaysTemplate)` on the result.
    ///
    /// - Parameter shadow: a shadow under the icon (#94). The icon gets smaller so the shadow fits in `size`.
    public convenience init(
        icon: FA.Icon,
        size: CGSize,
        orientation: UIImage.Orientation = .up,
        textColor: UIColor = .black,
        backgroundColor: UIColor = .clear,
        shadow: NSShadow? = nil
    ) {
        let format = UIGraphicsImageRendererFormat.preferred()
        format.opaque = false
        let image = UIGraphicsImageRenderer(size: size, format: format).image { context in
            let bounds = CGRect(origin: .zero, size: size)
            if backgroundColor != .clear {
                backgroundColor.setFill()
                context.fill(bounds)
            }
            var rect = bounds
            if let shadow {
                let offset = shadow.shadowOffset
                let blur = shadow.shadowBlurRadius
                // Room for the shadow on the side it falls to, so it is not cut off.
                rect = CGRect(x: blur + max(0, -offset.width), y: blur + max(0, -offset.height),
                              width: size.width - 2 * blur - abs(offset.width),
                              height: size.height - 2 * blur - abs(offset.height))
                let color = (shadow.shadowColor as? UIColor ?? UIColor.black.withAlphaComponent(1 / 3)).cgColor
                context.cgContext.setShadow(offset: offset, blur: blur, color: color)
            }
            icon.draw(in: context.cgContext, rect: rect, color: textColor.cgColor, flipped: true)
        }
        if let cgImage = image.cgImage {
            self.init(cgImage: cgImage, scale: image.scale, orientation: orientation)
        } else {
            self.init()
        }
    }

    /// Two icons on top of each other, for example a slash over a camera.
    ///
    /// - Parameter bgLarge: `true` makes the background icon twice the size of the top icon,
    ///   `false` makes it half the size.
    public convenience init(
        bgIcon: FA.Icon,
        orientation: UIImage.Orientation = .up,
        bgTextColor: UIColor = .black,
        bgBackgroundColor: UIColor = .clear,
        topIcon: FA.Icon,
        topTextColor: UIColor = .black,
        bgLarge: Bool = true,
        size: CGSize? = nil
    ) {
        let base = size ?? CGSize(width: 30, height: 30)
        let double = CGSize(width: base.width * 2, height: base.height * 2)
        let canvas = double
        let bgRect: CGRect
        let topRect: CGRect
        if bgLarge {
            bgRect = CGRect(origin: .zero, size: double)
            topRect = CGRect(x: base.width / 2, y: base.height / 2, width: base.width, height: base.height)
        } else {
            topRect = CGRect(origin: .zero, size: double)
            bgRect = CGRect(x: base.width / 2, y: base.height / 2, width: base.width, height: base.height)
        }
        let format = UIGraphicsImageRendererFormat.preferred()
        format.opaque = false
        let image = UIGraphicsImageRenderer(size: canvas, format: format).image { context in
            if bgBackgroundColor != .clear {
                bgBackgroundColor.setFill()
                context.fill(bgRect)
            }
            bgIcon.draw(in: context.cgContext, rect: bgRect, color: bgTextColor.cgColor, flipped: true)
            topIcon.draw(in: context.cgContext, rect: topRect, color: topTextColor.cgColor, flipped: true)
        }
        if let cgImage = image.cgImage {
            self.init(cgImage: cgImage, scale: image.scale, orientation: orientation)
        } else {
            self.init()
        }
    }
}

extension NSAttributedString {

    /// Text with an icon in the middle: `prefix`, icon, `postfix`.
    ///
    /// - Parameters:
    ///   - textFont: font of the prefix and postfix.
    ///   - iconSize: point size of the icon, `textFont.pointSize` when `nil`.
    ///   - color: color of the whole string, unchanged when `nil`.
    ///   - iconColor: color of the icon, `color` when `nil`.
    ///
    /// When there is text, the icon is centered vertically on the text's capital letters,
    /// so a bigger or smaller icon still lines up with the text.
    public static func fa(
        prefix: String = "",
        icon: FA.Icon?,
        postfix: String = "",
        textFont: UIFont,
        iconSize: CGFloat? = nil,
        color: UIColor? = nil,
        iconColor: UIColor? = nil
    ) -> NSAttributedString {
        var textAttributes: [NSAttributedString.Key: Any] = [.font: textFont]
        if let color { textAttributes[.foregroundColor] = color }
        let result = NSMutableAttributedString(string: prefix, attributes: textAttributes)
        if let icon {
            var iconAttributes = textAttributes
            let iconFont = UIFont.fontAwesome(icon.style, size: iconSize ?? textFont.pointSize)
            iconAttributes[.font] = iconFont
            if let iconColor = iconColor ?? color { iconAttributes[.foregroundColor] = iconColor }
            if !(prefix + postfix).isEmpty {
                let iconCenter = (iconFont.ascender + iconFont.descender) / 2
                iconAttributes[.baselineOffset] = textFont.capHeight / 2 - iconCenter
            }
            result.append(NSAttributedString(string: icon.text, attributes: iconAttributes))
        }
        result.append(NSAttributedString(string: postfix, attributes: textAttributes))
        return result
    }
}

/// The text font of an existing attributed string, ignoring Font Awesome fonts.
private func textFont(of text: NSAttributedString?, fallback: UIFont) -> UIFont {
    guard let text, text.length > 0 else { return fallback }
    let fontNames = Set(FA.Style.allCases.map(\.fontName))
    for index in [0, text.length - 1] {
        if let font = text.attribute(.font, at: index, effectiveRange: nil) as? UIFont, !fontNames.contains(font.fontName) {
            return font
        }
    }
    return fallback
}

// MARK: - UILabel

extension UILabel {

    /// The icon shown by the label. Setting it keeps the current point size.
    public var faIcon: FA.Icon? {
        get { FA.Icon(text: text, fontName: font?.fontName) }
        set {
            guard let newValue else { text = nil; return }
            font = .fontAwesome(newValue.style, size: font?.pointSize ?? UIFont.labelFontSize)
            text = newValue.text
            accessibilityLabel = newValue.label
        }
    }

    public func setFAIcon(icon: FA.Icon, iconSize: CGFloat) {
        font = .fontAwesome(icon.style, size: iconSize)
        text = icon.text
        accessibilityLabel = icon.label
    }

    public func setFAColor(color: UIColor) {
        textColor = color
        if let attributedText {
            let colored = NSMutableAttributedString(attributedString: attributedText)
            colored.addAttribute(.foregroundColor, value: color, range: NSRange(location: 0, length: colored.length))
            self.attributedText = colored
        }
    }

    /// Text with an icon: `prefixText`, icon, `postfixText`.
    ///
    /// - Parameters:
    ///   - size: point size of the text, the current size when `nil`.
    ///   - iconSize: point size of the icon, `size` when `nil`.
    ///   - iconColor: color of the icon, `textColor` when `nil`.
    public func setFAText(prefixText: String, icon: FA.Icon?, postfixText: String, size: CGFloat? = nil,
                          iconSize: CGFloat? = nil, iconColor: UIColor? = nil) {
        var base = textFont(of: attributedText, fallback: font ?? .systemFont(ofSize: UIFont.labelFontSize))
        if let size { base = base.withSize(size) }
        attributedText = .fa(prefix: prefixText, icon: icon, postfix: postfixText, textFont: base,
                             iconSize: iconSize ?? size, iconColor: iconColor)
    }
}

// MARK: - UIButton

extension UIButton {

    /// Shows the icon as the title for a state, in the current title point size. `nil` removes it (#74).
    public func setFAIcon(icon: FA.Icon?, forState state: UIControl.State = .normal) {
        setFAIcon(icon: icon, iconSize: titleLabel?.font.pointSize ?? UIFont.buttonFontSize, forState: state)
    }

    /// Shows the icon as the title for a state. `nil` removes it.
    public func setFAIcon(icon: FA.Icon?, iconSize: CGFloat, forState state: UIControl.State = .normal) {
        guard let icon else {
            setAttributedTitle(nil, for: state)
            setTitle(nil, for: state)
            accessibilityLabel = nil
            return
        }
        let color = titleColor(for: state)
        setAttributedTitle(.fa(icon: icon, textFont: .systemFont(ofSize: iconSize), iconSize: iconSize, color: color), for: state)
        accessibilityLabel = icon.label
    }

    /// Title with an icon: `prefixText`, icon, `postfixText`.
    public func setFAText(prefixText: String, icon: FA.Icon?, postfixText: String, size: CGFloat? = nil,
                          forState state: UIControl.State = .normal, iconSize: CGFloat? = nil, iconColor: UIColor? = nil) {
        var base = textFont(of: attributedTitle(for: state), fallback: titleLabel?.font ?? .systemFont(ofSize: UIFont.buttonFontSize))
        if let size { base = base.withSize(size) }
        let color = titleColor(for: state)
        setAttributedTitle(.fa(prefix: prefixText, icon: icon, postfix: postfixText, textFont: base,
                               iconSize: iconSize ?? size, color: color, iconColor: iconColor), for: state)
    }

    public func setFATitleColor(color: UIColor, forState state: UIControl.State = .normal) {
        setTitleColor(color, for: state)
        guard let title = attributedTitle(for: state) else { return }
        let colored = NSMutableAttributedString(attributedString: title)
        colored.addAttribute(.foregroundColor, value: color, range: NSRange(location: 0, length: colored.length))
        setAttributedTitle(colored, for: state)
    }
}

// MARK: - Bars

extension UIBarButtonItem {

    /// The icon as a template image that follows `tintColor` (23 pt, like a system bar icon).
    public var faIcon: FA.Icon? {
        get { (objc_getAssociatedObject(self, &AssociatedKeys.icon) as? FAIconBox)?.icon }
        set { setFAIcon(icon: newValue, iconSize: 23) }
    }

    public func setFAIcon(icon: FA.Icon?, iconSize: CGFloat) {
        objc_setAssociatedObject(self, &AssociatedKeys.icon, icon.map(FAIconBox.init), .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        guard let icon else { image = nil; return }
        image = UIImage(icon: icon, size: CGSize(width: iconSize, height: iconSize)).withRenderingMode(.alwaysTemplate)
        accessibilityLabel = icon.label
    }

    /// Title with an icon. Bar button titles cannot mix fonts, so the whole title uses the icon's font;
    /// letters fall back to the system font.
    public func setFAText(prefixText: String, icon: FA.Icon?, postfixText: String, size: CGFloat) {
        let font = UIFont.fontAwesome(icon?.style ?? .solid, size: size)
        // Bar button items only respect normal, highlighted, disabled and focused (#100).
        for state: UIControl.State in [.normal, .highlighted, .disabled, .focused] {
            setTitleTextAttributes([.font: font], for: state)
        }
        title = prefixText + (icon?.text ?? "") + postfixText
    }
}

extension UITabBarItem {

    /// Sets `image` and `selectedImage` from the icon.
    ///
    /// With the default `nil` colors the images are templates and follow the tab bar's tint colors.
    public func setFAIcon(
        icon: FA.Icon,
        size: CGSize? = nil,
        orientation: UIImage.Orientation = .up,
        textColor: UIColor? = nil,
        backgroundColor: UIColor = .clear,
        selectedTextColor: UIColor? = nil,
        selectedBackgroundColor: UIColor = .clear
    ) {
        let size = size ?? CGSize(width: 30, height: 30)
        func make(_ color: UIColor?, _ background: UIColor) -> UIImage {
            let image = UIImage(icon: icon, size: size, orientation: orientation, textColor: color ?? .black, backgroundColor: background)
            return image.withRenderingMode(color == nil ? .alwaysTemplate : .alwaysOriginal)
        }
        image = make(textColor, backgroundColor)
        selectedImage = make(selectedTextColor, selectedBackgroundColor)
        if let textColor { setTitleTextAttributes([.foregroundColor: textColor], for: .normal) }
        if let selectedTextColor { setTitleTextAttributes([.foregroundColor: selectedTextColor], for: .selected) }
        accessibilityLabel = accessibilityLabel ?? icon.label
    }
}

extension UISegmentedControl {

    /// Shows the icon as the segment's image (a template that follows the control's colors).
    public func setFAIcon(icon: FA.Icon, forSegmentAtIndex segment: Int, iconSize: CGFloat = 20) {
        let image = UIImage(icon: icon, size: CGSize(width: iconSize, height: iconSize)).withRenderingMode(.alwaysTemplate)
        image.accessibilityLabel = icon.label
        setImage(image, forSegmentAt: segment)
    }
}

// MARK: - Controls

extension UITextField {

    public func setRightViewFAIcon(icon: FA.Icon, rightViewMode: UITextField.ViewMode = .always,
                                   orientation: UIImage.Orientation = .up, textColor: UIColor = .black,
                                   backgroundColor: UIColor = .clear, size: CGSize? = nil) {
        rightView = UIImageView(image: UIImage(icon: icon, size: size ?? CGSize(width: 30, height: 30),
                                               orientation: orientation, textColor: textColor, backgroundColor: backgroundColor))
        self.rightViewMode = rightViewMode
    }

    public func setLeftViewFAIcon(icon: FA.Icon, leftViewMode: UITextField.ViewMode = .always,
                                  orientation: UIImage.Orientation = .up, textColor: UIColor = .black,
                                  backgroundColor: UIColor = .clear, size: CGSize? = nil) {
        leftView = UIImageView(image: UIImage(icon: icon, size: size ?? CGSize(width: 30, height: 30),
                                              orientation: orientation, textColor: textColor, backgroundColor: backgroundColor))
        self.leftViewMode = leftViewMode
    }
}

extension UIImageView {

    /// Shows the icon in the view's size (or `size`).
    public func setFAIconWithName(icon: FA.Icon, textColor: UIColor, orientation: UIImage.Orientation = .up,
                                  backgroundColor: UIColor = .clear, size: CGSize? = nil) {
        image = UIImage(icon: icon, size: size ?? bounds.size, orientation: orientation,
                        textColor: textColor, backgroundColor: backgroundColor)
        accessibilityLabel = icon.label
    }
}

extension UIStepper {

    public func setFABackgroundImage(icon: FA.Icon, forState state: UIControl.State = .normal) {
        setBackgroundImage(UIImage(icon: icon, size: CGSize(width: 47, height: 29)), for: state)
    }

    public func setFAIncrementImage(icon: FA.Icon, forState state: UIControl.State = .normal) {
        setIncrementImage(UIImage(icon: icon, size: CGSize(width: 16, height: 16)).withRenderingMode(.alwaysTemplate), for: state)
    }

    public func setFADecrementImage(icon: FA.Icon, forState state: UIControl.State = .normal) {
        setDecrementImage(UIImage(icon: icon, size: CGSize(width: 16, height: 16)).withRenderingMode(.alwaysTemplate), for: state)
    }
}

extension UISlider {

    public func setFAMaximumValueImage(icon: FA.Icon, orientation: UIImage.Orientation = .up, customSize: CGSize? = nil) {
        maximumValueImage = UIImage(icon: icon, size: customSize ?? CGSize(width: 25, height: 25), orientation: orientation)
            .withRenderingMode(.alwaysTemplate)
    }

    public func setFAMinimumValueImage(icon: FA.Icon, orientation: UIImage.Orientation = .up, customSize: CGSize? = nil) {
        minimumValueImage = UIImage(icon: icon, size: customSize ?? CGSize(width: 25, height: 25), orientation: orientation)
            .withRenderingMode(.alwaysTemplate)
    }
}

extension UIViewController {

    /// Shows the icon as the navigation bar title (23 pt).
    public var faTitle: FA.Icon? {
        get {
            let font = navigationController?.navigationBar.titleTextAttributes?[.font] as? UIFont
            return FA.Icon(text: title, fontName: font?.fontName)
        }
        set {
            if let newValue {
                var attributes = navigationController?.navigationBar.titleTextAttributes ?? [:]
                attributes[.font] = UIFont.fontAwesome(newValue.style, size: 23)
                navigationController?.navigationBar.titleTextAttributes = attributes
            }
            title = newValue?.text
        }
    }
}

// MARK: - Storage

private enum AssociatedKeys {
    nonisolated(unsafe) static var icon: UInt8 = 0
}

private final class FAIconBox {
    let icon: FA.Icon
    init(_ icon: FA.Icon) { self.icon = icon }
}
#endif
