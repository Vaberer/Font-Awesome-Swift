#if canImport(UIKit)
import Testing
import UIKit
@testable import FontAwesomeSwift

@MainActor
@Suite("UIKit")
struct UIKitTests {

    @Test func fontIsAvailable() {
        for style in FA.Style.allCases {
            #expect(UIFont.fontAwesome(style, size: 20).fontName == style.fontName)
        }
    }

    @Test func imageHasRequestedSize() {
        let image = UIImage(icon: .brands(.github), size: CGSize(width: 30, height: 20), textColor: .red)
        #expect(image.size == CGSize(width: 30, height: 20))
        #expect(image.cgImage != nil)
    }

    @Test("Shadow falls in the direction of its offset and fits in the image (#94)")
    func imageShadow() throws {
        let shadow = NSShadow()
        shadow.shadowOffset = CGSize(width: 0, height: 6)
        shadow.shadowBlurRadius = 0
        shadow.shadowColor = UIColor.red
        let image = UIImage(icon: .solid(.square), size: CGSize(width: 40, height: 40), textColor: .black, shadow: shadow)
        #expect(image.size == CGSize(width: 40, height: 40))
        let cgImage = try #require(image.cgImage)
        let rows = try #require(lowestRows(in: cgImage))
        // In a top-left image a downward shadow has red pixels below the lowest black pixel.
        #expect(rows.red > rows.black)
    }

    @Test func stackedImageIsTwiceTheSize() {
        let image = UIImage(bgIcon: .solid(.circle), topIcon: .brands(.twitter), bgLarge: true, size: CGSize(width: 20, height: 20))
        #expect(image.size == CGSize(width: 40, height: 40))
    }

    @Test func labelIcon() {
        let label = UILabel()
        label.font = .systemFont(ofSize: 21)
        label.faIcon = .solid(.house)
        #expect(label.font.fontName == "FontAwesome7Free-Solid")
        #expect(label.font.pointSize == 21)
        #expect(label.faIcon == .solid(.house))
        #expect(label.accessibilityLabel == "House")

        label.setFAIcon(icon: .regular(.star), iconSize: 30)
        #expect(label.faIcon == .regular(.star))
        #expect(label.font.pointSize == 30)
    }

    @Test func labelTextWithIcon() throws {
        let label = UILabel()
        label.setFAText(prefixText: "follow me on ", icon: .brands(.github), postfixText: "!", size: 15, iconSize: 25)
        let text = try #require(label.attributedText)
        #expect(text.string == "follow me on \u{F09B}!")
        let iconFont = try #require(text.attribute(.font, at: 13, effectiveRange: nil) as? UIFont)
        #expect(iconFont.fontName == "FontAwesome7Brands-Regular")
        #expect(iconFont.pointSize == 25)
        let textFont = try #require(text.attribute(.font, at: 0, effectiveRange: nil) as? UIFont)
        #expect(textFont.pointSize == 15)
    }

    @Test("Icon color differs from text color and the icon is centered on the text (#71, #27)")
    func labelIconColorAndCentering() throws {
        let label = UILabel()
        label.textColor = .black
        label.setFAText(prefixText: "a ", icon: .solid(.star), postfixText: "", size: 14, iconSize: 28, iconColor: .orange)
        let text = try #require(label.attributedText)
        #expect(text.attribute(.foregroundColor, at: 2, effectiveRange: nil) as? UIColor == .orange)
        #expect(text.attribute(.foregroundColor, at: 0, effectiveRange: nil) == nil)
        let offset = try #require(text.attribute(.baselineOffset, at: 2, effectiveRange: nil) as? CGFloat)
        #expect(offset < 0)
    }

    @Test func buttonIcon() throws {
        let button = UIButton(type: .system)
        button.setFAIcon(icon: .solid(.gear), iconSize: 22, forState: .normal)
        let title = try #require(button.attributedTitle(for: .normal))
        #expect(title.string == FA.Icon.solid(.gear).text)
        button.setFATitleColor(color: .red)
        let color = button.attributedTitle(for: .normal)?.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor
        #expect(color == .red)

        button.setFAIcon(icon: nil, forState: .normal)
        #expect(button.attributedTitle(for: .normal) == nil)
        #expect(button.accessibilityLabel == nil)
    }

    @Test func barButtonItemIcon() {
        let item = UIBarButtonItem()
        item.faIcon = .solid(.bars)
        #expect(item.faIcon == .solid(.bars))
        #expect(item.image?.renderingMode == .alwaysTemplate)
    }

    @Test func tabBarItemDefaultsToTemplates() {
        let item = UITabBarItem()
        item.setFAIcon(icon: .solid(.house))
        #expect(item.image?.renderingMode == .alwaysTemplate)
        item.setFAIcon(icon: .solid(.house), textColor: .red, selectedTextColor: .blue)
        #expect(item.image?.renderingMode == .alwaysOriginal)
    }

    @Test func segmentedControlUsesImages() {
        let control = UISegmentedControl(items: ["a", "b"])
        control.setFAIcon(icon: .brands(.apple), forSegmentAtIndex: 1)
        #expect(control.imageForSegment(at: 1) != nil)
    }

    @Test func textFieldViews() {
        let field = UITextField()
        field.setLeftViewFAIcon(icon: .solid(.magnifyingGlass))
        field.setRightViewFAIcon(icon: .solid(.xmark), rightViewMode: .whileEditing)
        #expect(field.leftView is UIImageView)
        #expect(field.rightViewMode == .whileEditing)
    }

    @available(*, deprecated)
    @Test func legacyAPIStillWorks() {
        let label = UILabel()
        label.FAIcon = .FAGithub
        #expect(label.faIcon == .brands(.github))
        let image = UIImage(icon: FAType.FATwitter, size: CGSize(width: 10, height: 10))
        #expect(image.size == CGSize(width: 10, height: 10))
    }
}

/// The lowest row (from the top) with a black pixel and with a red pixel.
private func lowestRows(in image: CGImage) -> (black: Int, red: Int)? {
    var data = [UInt8](repeating: 0, count: image.width * image.height * 4)
    guard let context = CGContext(data: &data, width: image.width, height: image.height, bitsPerComponent: 8,
                                  bytesPerRow: image.width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                  bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
    context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
    var black = -1, red = -1
    for y in 0..<image.height {
        for x in 0..<image.width {
            let i = (y * image.width + x) * 4
            guard data[i + 3] > 200 else { continue }
            if data[i] < 60, data[i + 1] < 60 { black = y }
            if data[i] > 200, data[i + 1] < 60 { red = y }
        }
    }
    return (black, red)
}
#endif
