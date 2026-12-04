// The 1.x API with FAType (Font Awesome 4.7 names), kept so existing code still compiles.
// Every declaration is deprecated and forwards to the FA.Icon API. See MIGRATION.md.

@available(*, deprecated, message: "Use FA.Icon")
extension FAType {
    /// The glyph of the mapped Font Awesome 7 icon.
    public var text: String? { icon.text }

    /// Finds a 1.x case by its Font Awesome 4.7 name, for example `"twitter-square"`.
    public static func withLookupKey(_ key: String) -> FAType? { FAType(rawValue: key) }

    /// The Font Awesome 4.7 name.
    public var lookupKey: String? { rawValue }
}

#if canImport(UIKit)
import UIKit


extension UIImage {
    @available(*, deprecated, message: "Use init(icon: FA.Icon, ...)")
    public convenience init(icon: FAType, size: CGSize, orientation: UIImage.Orientation = .up,
                            textColor: UIColor = .black, backgroundColor: UIColor = .clear) {
        self.init(icon: icon.icon, size: size, orientation: orientation, textColor: textColor, backgroundColor: backgroundColor)
    }

    @available(*, deprecated, message: "Use init(bgIcon: FA.Icon, ...)")
    public convenience init(bgIcon: FAType, orientation: UIImage.Orientation = .up, bgTextColor: UIColor = .black,
                            bgBackgroundColor: UIColor = .clear, topIcon: FAType, topTextColor: UIColor = .black,
                            bgLarge: Bool? = true, size: CGSize? = nil) {
        self.init(bgIcon: bgIcon.icon, orientation: orientation, bgTextColor: bgTextColor, bgBackgroundColor: bgBackgroundColor,
                  topIcon: topIcon.icon, topTextColor: topTextColor, bgLarge: bgLarge ?? true, size: size)
    }
}

extension UILabel {
    @available(*, deprecated, renamed: "faIcon")
    public var FAIcon: FAType? {
        get { nil }
        set { faIcon = newValue?.icon }
    }

    @available(*, deprecated, message: "Use setFAIcon(icon: FA.Icon, iconSize:)")
    public func setFAIcon(icon: FAType, iconSize: CGFloat) { setFAIcon(icon: icon.icon, iconSize: iconSize) }

    @available(*, deprecated, message: "Use setFAText(prefixText:icon: FA.Icon, ...)")
    public func setFAText(prefixText: String, icon: FAType?, postfixText: String, size: CGFloat?, iconSize: CGFloat? = nil) {
        setFAText(prefixText: prefixText, icon: icon?.icon, postfixText: postfixText, size: size, iconSize: iconSize)
    }
}

extension UIButton {
    @available(*, deprecated, message: "Use setFAIcon(icon: FA.Icon, forState:)")
    public func setFAIcon(icon: FAType, forState state: UIControl.State) { setFAIcon(icon: icon.icon, forState: state) }

    @available(*, deprecated, message: "Use setFAIcon(icon: FA.Icon, iconSize:forState:)")
    public func setFAIcon(icon: FAType, iconSize: CGFloat, forState state: UIControl.State) {
        setFAIcon(icon: icon.icon, iconSize: iconSize, forState: state)
    }

    @available(*, deprecated, message: "Use setFAText(prefixText:icon: FA.Icon, ...)")
    public func setFAText(prefixText: String, icon: FAType?, postfixText: String, size: CGFloat?,
                          forState state: UIControl.State, iconSize: CGFloat? = nil) {
        setFAText(prefixText: prefixText, icon: icon?.icon, postfixText: postfixText, size: size, forState: state, iconSize: iconSize)
    }
}

extension UIBarButtonItem {
    @available(*, deprecated, renamed: "faIcon")
    public var FAIcon: FAType? {
        get { nil }
        set { faIcon = newValue?.icon }
    }

    @available(*, deprecated, message: "Use setFAIcon(icon: FA.Icon, iconSize:)")
    public func setFAIcon(icon: FAType, iconSize: CGFloat) { setFAIcon(icon: icon.icon, iconSize: iconSize) }

    @available(*, deprecated, message: "Use setFAText(prefixText:icon: FA.Icon, ...)")
    public func setFAText(prefixText: String, icon: FAType?, postfixText: String, size: CGFloat) {
        setFAText(prefixText: prefixText, icon: icon?.icon, postfixText: postfixText, size: size)
    }
}

extension UITabBarItem {
    @available(*, deprecated, message: "Use setFAIcon(icon: FA.Icon, ...)")
    public func setFAIcon(icon: FAType, size: CGSize? = nil, orientation: UIImage.Orientation = .up,
                          textColor: UIColor = .black, backgroundColor: UIColor = .clear,
                          selectedTextColor: UIColor = .black, selectedBackgroundColor: UIColor = .clear) {
        setFAIcon(icon: icon.icon, size: size, orientation: orientation, textColor: textColor, backgroundColor: backgroundColor,
                  selectedTextColor: selectedTextColor, selectedBackgroundColor: selectedBackgroundColor)
    }
}

extension UISegmentedControl {
    @available(*, deprecated, message: "Use setFAIcon(icon: FA.Icon, forSegmentAtIndex:)")
    public func setFAIcon(icon: FAType, forSegmentAtIndex segment: Int) { setFAIcon(icon: icon.icon, forSegmentAtIndex: segment) }
}

extension UITextField {
    @available(*, deprecated, message: "Use setRightViewFAIcon(icon: FA.Icon, ...)")
    public func setRightViewFAIcon(icon: FAType, rightViewMode: UITextField.ViewMode = .always, orientation: UIImage.Orientation = .up,
                                   textColor: UIColor = .black, backgroundColor: UIColor = .clear, size: CGSize? = nil) {
        setRightViewFAIcon(icon: icon.icon, rightViewMode: rightViewMode, orientation: orientation,
                           textColor: textColor, backgroundColor: backgroundColor, size: size)
    }

    @available(*, deprecated, message: "Use setLeftViewFAIcon(icon: FA.Icon, ...)")
    public func setLeftViewFAIcon(icon: FAType, leftViewMode: UITextField.ViewMode = .always, orientation: UIImage.Orientation = .up,
                                  textColor: UIColor = .black, backgroundColor: UIColor = .clear, size: CGSize? = nil) {
        setLeftViewFAIcon(icon: icon.icon, leftViewMode: leftViewMode, orientation: orientation,
                          textColor: textColor, backgroundColor: backgroundColor, size: size)
    }
}

extension UIImageView {
    @available(*, deprecated, message: "Use setFAIconWithName(icon: FA.Icon, ...)")
    public func setFAIconWithName(icon: FAType, textColor: UIColor, orientation: UIImage.Orientation = .up,
                                  backgroundColor: UIColor = .clear, size: CGSize? = nil) {
        setFAIconWithName(icon: icon.icon, textColor: textColor, orientation: orientation, backgroundColor: backgroundColor, size: size)
    }
}

extension UIStepper {
    @available(*, deprecated, message: "Use the FA.Icon overload")
    public func setFABackgroundImage(icon: FAType, forState state: UIControl.State) { setFABackgroundImage(icon: icon.icon, forState: state) }

    @available(*, deprecated, message: "Use the FA.Icon overload")
    public func setFAIncrementImage(icon: FAType, forState state: UIControl.State) { setFAIncrementImage(icon: icon.icon, forState: state) }

    @available(*, deprecated, message: "Use the FA.Icon overload")
    public func setFADecrementImage(icon: FAType, forState state: UIControl.State) { setFADecrementImage(icon: icon.icon, forState: state) }
}

extension UISlider {
    @available(*, deprecated, message: "Use the FA.Icon overload")
    public func setFAMaximumValueImage(icon: FAType, orientation: UIImage.Orientation = .up, customSize: CGSize? = nil) {
        setFAMaximumValueImage(icon: icon.icon, orientation: orientation, customSize: customSize)
    }

    @available(*, deprecated, message: "Use the FA.Icon overload")
    public func setFAMinimumValueImage(icon: FAType, orientation: UIImage.Orientation = .up, customSize: CGSize? = nil) {
        setFAMinimumValueImage(icon: icon.icon, orientation: orientation, customSize: customSize)
    }
}

extension UIViewController {
    @available(*, deprecated, renamed: "faTitle")
    public var FATitle: FAType? {
        get { nil }
        set { faTitle = newValue?.icon }
    }
}
#endif
