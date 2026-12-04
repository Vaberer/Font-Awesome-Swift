#if os(macOS)
import AppKit
import Testing
@testable import FontAwesomeSwift

@MainActor
@Suite("AppKit")
struct AppKitTests {

    @Test func fontIsAvailable() {
        for style in FA.Style.allCases {
            #expect(NSFont.fontAwesome(style, size: 20).fontName == style.fontName)
        }
    }

    @Test func imageIsTemplateWithoutColor() throws {
        let template = NSImage(icon: .brands(.github), size: CGSize(width: 24, height: 24))
        #expect(template.isTemplate)
        #expect(template.accessibilityDescription == "Github")
        let colored = NSImage(icon: .brands(.github), size: CGSize(width: 24, height: 24), textColor: .red)
        #expect(!colored.isTemplate)
        let cgImage = try #require(colored.cgImage(forProposedRect: nil, context: nil, hints: nil))
        #expect(cgImage.width >= 24)
    }

    @Test func buttonAndImageView() {
        let button = NSButton()
        button.setFAIcon(icon: .solid(.gear))
        #expect(button.image?.isTemplate == true)
        button.setFAIcon(icon: nil)
        #expect(button.image == nil)

        let imageView = NSImageView(frame: CGRect(x: 0, y: 0, width: 32, height: 32))
        imageView.setFAIcon(icon: .solid(.house))
        #expect(imageView.image?.size == CGSize(width: 32, height: 32))
    }

    @Test func textFieldWithIcon() {
        let field = NSTextField(labelWithString: "")
        field.setFAText(prefixText: "Star ", icon: .regular(.star), postfixText: "", size: 13, iconSize: 18, iconColor: .orange)
        let text = field.attributedStringValue
        #expect(text.string == "Star \u{F005}")
        #expect((text.attribute(.font, at: 5, effectiveRange: nil) as? NSFont)?.fontName == "FontAwesome7Free-Regular")
        #expect(text.attribute(.foregroundColor, at: 5, effectiveRange: nil) as? NSColor == .orange)
    }
}
#endif

#if os(macOS)
/// The AppKit code from README.md.
@MainActor
@Test func readmeAppKitExamples() {
    _ = NSImage(icon: .brands(.github), size: CGSize(width: 16, height: 16))
    _ = NSImage(icon: .solid(.heart), size: CGSize(width: 32, height: 32), textColor: .systemRed)
    let button = NSButton(), imageView = NSImageView(), textField = NSTextField()
    button.setFAIcon(icon: .solid(.gear))
    imageView.setFAIcon(icon: .solid(.house))
    textField.setFAText(prefixText: "Star ", icon: .regular(.star), postfixText: "", iconColor: .systemOrange)
    #expect(NSFont.fontAwesome(.solid, size: 20).pointSize == 20)
}
#endif
