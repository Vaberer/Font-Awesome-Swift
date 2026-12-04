import CoreGraphics
import CoreText
import Foundation

extension FA.Icon {

    /// The glyph of the icon in its font, or `nil` if the font does not contain it.
    func glyph(in font: CTFont) -> CGGlyph? {
        var utf16 = Array(String(text).utf16)
        var glyphs = [CGGlyph](repeating: 0, count: utf16.count)
        guard CTFontGetGlyphsForCharacters(font, &utf16, &glyphs, utf16.count), glyphs[0] != 0 else { return nil }
        return glyphs[0]
    }

    /// Whether the bundled font of ``style`` has a glyph for this icon.
    public var hasGlyph: Bool {
        glyph(in: FA.ctFont(style, size: 16)) != nil
    }

    /// Draws the icon centered in `rect`, as large as fits, the way Font Awesome centers it on the web
    /// (the glyph's advance width and the font's line height, not the tight outline).
    ///
    /// - Parameter flipped: pass `true` for a top-left origin context (UIKit), `false` for CoreGraphics.
    public func draw(in context: CGContext, rect: CGRect, color: CGColor, flipped: Bool) {
        let unit = FA.ctFont(style, size: 1)
        guard var glyph = glyph(in: unit) else { return }
        var advance = CGSize.zero
        CTFontGetAdvancesForGlyphs(unit, .horizontal, &glyph, &advance, 1)
        let lineHeight = CTFontGetAscent(unit) + CTFontGetDescent(unit)
        guard advance.width > 0, lineHeight > 0 else { return }

        let size = min(rect.width / advance.width, rect.height / lineHeight)
        let font = FA.ctFont(style, size: size)
        let width = advance.width * size
        let height = lineHeight * size
        let x = rect.minX + (rect.width - width) / 2
        let bottom = (rect.height - height) / 2 + CTFontGetDescent(font)

        context.saveGState()
        if flipped {
            context.translateBy(x: 0, y: rect.maxY)
            context.scaleBy(x: 1, y: -1)
            context.translateBy(x: 0, y: -rect.minY)
        }
        context.setFillColor(color)
        var position = CGPoint(x: x, y: rect.minY + bottom)
        CTFontDrawGlyphs(font, &glyph, &position, 1, context)
        context.restoreGState()
    }

    /// Renders the icon to a bitmap.
    ///
    /// - Parameters:
    ///   - size: size in points; the bitmap is `size × scale` pixels.
    ///   - color: glyph color.
    ///   - backgroundColor: fills the whole image when set.
    ///   - scale: pixels per point.
    public func cgImage(size: CGSize, color: CGColor, backgroundColor: CGColor? = nil, scale: CGFloat = 3) -> CGImage? {
        let width = Int((size.width * scale).rounded(.up))
        let height = Int((size.height * scale).rounded(.up))
        guard width > 0, height > 0,
              let space = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
                                      space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        else { return nil }
        context.scaleBy(x: scale, y: scale)
        let rect = CGRect(origin: .zero, size: size)
        if let backgroundColor {
            context.setFillColor(backgroundColor)
            context.fill(rect)
        }
        draw(in: context, rect: rect, color: color, flipped: false)
        return context.makeImage()
    }

    /// Finds the icon of a style by its code point.
    public init?(unicode: UInt32, style: FA.Style) {
        let match: FA.Icon? = switch style {
        case .solid: FA.Solid.allCases.first { $0.unicode == unicode }.map(FA.Icon.init)
        case .regular: FA.Regular.allCases.first { $0.unicode == unicode }.map(FA.Icon.init)
        case .brands: FA.Brands.allCases.first { $0.unicode == unicode }.map(FA.Icon.init)
        }
        guard let match else { return nil }
        self = match
    }

    /// Finds the icon from a one glyph string and a font name, for example a label's text and font.
    init?(text: String?, fontName: String?) {
        guard let text, let scalar = text.unicodeScalars.first, text.unicodeScalars.count == 1,
              let style = FA.Style.allCases.first(where: { $0.fontName == fontName }) else { return nil }
        self.init(unicode: scalar.value, style: style)
    }
}
