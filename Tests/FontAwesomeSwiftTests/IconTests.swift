import CoreGraphics
import CoreText
import Testing
@testable import FontAwesomeSwift

@Suite("Icons and fonts")
struct IconTests {

    @Test("Every style's font is bundled and registers", arguments: FA.Style.allCases)
    func fontRegisters(style: FA.Style) {
        let font = FA.ctFont(style, size: 20)
        #expect(CTFontCopyPostScriptName(font) as String == style.fontName)
    }

    @Test("Every generated icon has a glyph in its font", arguments: FA.Style.allCases)
    func everyIconHasGlyph(style: FA.Style) {
        let icons = FA.Icon.all.filter { $0.style == style }
        #expect(!icons.isEmpty)
        let missing = icons.filter { !$0.hasGlyph }.map(\.name)
        #expect(missing.isEmpty, "No glyph for: \(missing.prefix(20))")
    }

    @Test func iconCounts() {
        #expect(FA.Solid.allCases.count > 1_000)
        #expect(FA.Regular.allCases.count > 100)
        #expect(FA.Brands.allCases.count > 400)
        #expect(FA.Icon.all.count == FA.Solid.allCases.count + FA.Regular.allCases.count + FA.Brands.allCases.count)
    }

    @Test func caseNamesFollowFontAwesomeNames() {
        #expect(FA.Solid.arrowRight.rawValue == "arrow-right")
        #expect(FA.Solid.house.unicode == 0xF015)
        #expect(FA.Solid.house.label == "House")
        #expect(FA.Brands.github.rawValue == "github")
        #expect(FA.Brands.fiveHundredPx.rawValue == "500px")
        #expect(FA.Solid.zero.rawValue == "0")
        #expect(FA.Solid.repeat.rawValue == "repeat")
    }

    @Test func iconValue() {
        let icon: FA.Icon = .solid(.house)
        #expect(icon.style == .solid)
        #expect(icon.name == "house")
        #expect(icon.text == "\u{F015}")
        #expect(icon == FA.Solid.house.icon)
        #expect(icon != .regular(.house))
        #expect(icon.description == "solid:house")
    }

    @Test("Lookup by name and alias", arguments: [
        ("house", nil, FA.Icon.solid(.house)),
        ("home", nil, .solid(.house)),
        ("star", FA.Style.regular, .regular(.star)),
        ("github", nil, .brands(.github)),
    ])
    func lookup(name: String, style: FA.Style?, expected: FA.Icon) {
        #expect(FA.Icon(name: name, style: style) == expected)
    }

    @Test func lookupFailsForUnknownNames() {
        #expect(FA.Icon(name: "no-such-icon") == nil)
        #expect(FA.Icon(name: "github", style: .solid) == nil)
    }

    @Test func lookupByUnicode() {
        #expect(FA.Icon(unicode: 0xF015, style: .solid) == .solid(.house))
        #expect(FA.Icon(text: "\u{F015}", fontName: "FontAwesome7Free-Solid") == .solid(.house))
        #expect(FA.Icon(text: "ab", fontName: "FontAwesome7Free-Solid") == nil)
    }

    @Test func versionIsSet() {
        #expect(FA.fontAwesomeVersion.hasPrefix("7."))
    }
}

@Suite("Rendering")
struct RenderingTests {

    @Test func rendersNonEmptyBitmap() throws {
        let image = try #require(FA.Icon.solid(.house).cgImage(size: CGSize(width: 32, height: 32),
                                                                color: CGColor(gray: 0, alpha: 1), scale: 2))
        #expect(image.width == 64)
        #expect(image.height == 64)
        #expect(opaquePixels(in: image) > 200)
    }

    @Test func iconIsCentered() throws {
        let image = try #require(FA.Icon.solid(.circle).cgImage(size: CGSize(width: 40, height: 40),
                                                                 color: CGColor(gray: 0, alpha: 1), scale: 1))
        let box = try #require(opaqueBounds(in: image))
        #expect(abs(box.midX - 20) <= 1.5)
        #expect(abs(box.midY - 20) <= 1.5)
        #expect(box.width > 30)
    }

    @Test func backgroundFillsImage() throws {
        let image = try #require(FA.Icon.solid(.house).cgImage(size: CGSize(width: 10, height: 10),
                                                                color: CGColor(gray: 0, alpha: 1),
                                                                backgroundColor: CGColor(gray: 1, alpha: 1), scale: 1))
        #expect(opaquePixels(in: image) == 100)
    }
}

@Suite("1.x compatibility")
struct LegacyTests {

    @available(*, deprecated)
    @Test func legacyNamesMapToNewIcons() {
        #expect(FAType.FAHome.icon == .solid(.house))
        #expect(FAType.FAGithub.icon == .brands(.github))
        #expect(FAType.FAStarO.icon == .regular(.star))
        #expect(FAType.FATwitterSquare.icon == .brands(.squareTwitter))
        #expect(FAType.withLookupKey("home") == .FAHome)
        #expect(FAType.FAHome.text == "\u{F015}")
    }
}

// MARK: - Helpers

private func rgba(_ image: CGImage) -> [UInt8] {
    var data = [UInt8](repeating: 0, count: image.width * image.height * 4)
    let context = CGContext(data: &data, width: image.width, height: image.height, bitsPerComponent: 8,
                            bytesPerRow: image.width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
                            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
    return data
}

private func opaquePixels(in image: CGImage) -> Int {
    let data = rgba(image)
    return stride(from: 3, to: data.count, by: 4).filter { data[$0] > 128 }.count
}

private func opaqueBounds(in image: CGImage) -> CGRect? {
    let data = rgba(image)
    var minX = Int.max, minY = Int.max, maxX = -1, maxY = -1
    for y in 0..<image.height {
        for x in 0..<image.width where data[(y * image.width + x) * 4 + 3] > 128 {
            minX = min(minX, x); maxX = max(maxX, x); minY = min(minY, y); maxY = max(maxY, y)
        }
    }
    guard maxX >= 0 else { return nil }
    return CGRect(x: minX, y: minY, width: maxX - minX + 1, height: maxY - minY + 1)
}
