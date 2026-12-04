// Renders resources/banner-{light,dark}.png (1280×640, also the social preview) and resources/swiftui-{light,dark}.png.

import SwiftUI
import FontAwesomeSwift

struct Palette {
    let dark: Bool
    var bg: Color { dark ? Color(red: 0.05, green: 0.07, blue: 0.09) : Color(red: 0.97, green: 0.97, blue: 0.98) }
    var card: Color { dark ? Color(red: 0.09, green: 0.11, blue: 0.14) : .white }
    var stroke: Color { dark ? Color.white.opacity(0.08) : Color.black.opacity(0.07) }
    var text: Color { dark ? Color(white: 0.94) : Color(white: 0.1) }
    var secondary: Color { dark ? Color(white: 0.62) : Color(white: 0.4) }
    var icon: Color { dark ? Color(white: 0.85) : Color(white: 0.18) }
    let accent = Color(red: 0.94, green: 0.32, blue: 0.22)   // Swift orange-red
    let blue = Color(red: 0.33, green: 0.52, blue: 0.98)
}

let gridIcons: [FA.Icon] = [
    .solid(.house), .solid(.magnifyingGlass), .solid(.heart), .regular(.star), .solid(.bell), .solid(.gear),
    .solid(.code), .solid(.cameraRetro), .solid(.cloud), .solid(.bolt), .regular(.paperPlane), .solid(.codeBranch),
    .solid(.mugHot), .solid(.rocket), .solid(.leaf), .solid(.music), .solid(.lock), .regular(.calendar),
    .solid(.mapLocationDot), .regular(.comments), .solid(.cartShopping), .solid(.palette), .solid(.wandMagicSparkles), .regular(.user),
]

struct Banner: View {
    let p: Palette
    var body: some View {
        HStack(spacing: 56) {
            VStack(alignment: .leading, spacing: 22) {
                Text(fa: .solid(.icons), size: 40)
                    .foregroundStyle(.white)
                    .frame(width: 76, height: 76)
                    .background(LinearGradient(colors: [p.accent, .orange], startPoint: .topLeading, endPoint: .bottomTrailing),
                                in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                Text("Font Awesome Swift")
                    .font(.system(size: 60, weight: .bold, design: .rounded))
                    .foregroundStyle(p.text)
                Text("Font Awesome 7 icons for SwiftUI, UIKit and AppKit.\nType-safe, generated, Swift 6.")
                    .font(.system(size: 26, weight: .regular))
                    .foregroundStyle(p.secondary)
                    .lineSpacing(6)
                HStack(spacing: 10) {
                    chip("2,163 icons"); chip("Swift 6"); chip("iOS · macOS · tvOS · visionOS")
                }
                .padding(.top, 6)
            }
            .frame(width: 600, alignment: .leading)

            let columns = Array(repeating: GridItem(.fixed(64), spacing: 14), count: 6)
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(Array(gridIcons.enumerated()), id: \.offset) { i, icon in
                    Text(fa: icon, size: 28)
                        .foregroundStyle(i == 2 ? p.accent : i == 9 ? Color.orange : i == 6 ? p.blue : i == 14 ? Color.green : p.icon)
                        .frame(width: 64, height: 64)
                        .background(p.card, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(p.stroke))
                }
            }
            .frame(width: 470)
        }
        .padding(.horizontal, 70)
        .frame(width: 1280, height: 640)
        .background(p.bg)
    }
    func chip(_ s: String) -> some View {
        Text(s).font(.system(size: 17, weight: .medium)).foregroundStyle(p.text)
            .padding(.horizontal, 14).padding(.vertical, 8)
            .background(p.card, in: Capsule()).overlay(Capsule().stroke(p.stroke))
    }
}

struct CodeLine: View {
    let p: Palette; let parts: [(String, Color)]
    var body: some View {
        parts.reduce(Text("")) { $0 + Text($1.0).foregroundColor($1.1) }
            .font(.system(size: 19, design: .monospaced))
    }
}

struct Showcase: View {
    let p: Palette
    var kw: Color { p.dark ? Color(red: 0.99, green: 0.47, blue: 0.66) : Color(red: 0.66, green: 0.05, blue: 0.57) }
    var ty: Color { p.dark ? Color(red: 0.55, green: 0.8, blue: 1) : Color(red: 0.11, green: 0.36, blue: 0.62) }
    var st: Color { p.dark ? Color(red: 0.99, green: 0.55, blue: 0.4) : Color(red: 0.77, green: 0.1, blue: 0.09) }
    var body: some View {
        let rows: [([(String, Color)], AnyView)] = [
            ([("Text", ty), ("(fa: .", p.text), ("solid", kw), ("(.house))", p.text)],
             AnyView(Text(fa: .solid(.house), size: 26).foregroundStyle(p.text))),
            ([("Text", ty), ("(fa: .", p.text), ("brands", kw), ("(.github), size: 30)", p.text)],
             AnyView(Text(fa: .brands(.github), size: 30).foregroundStyle(.purple))),
            ([("Label", ty), ("(", p.text), ("\"Settings\"", st), (", fa: .", p.text), ("solid", kw), ("(.gear))", p.text)],
             AnyView(Label("Settings", fa: .solid(.gear)).font(.system(size: 22)).foregroundStyle(p.text))),
            ([("Text", ty), ("(", p.text), ("\"Made with \\(fa: .solid(.heart)) in Swift\"", st), (")", p.text)],
             AnyView(Text("Made with \(fa: .solid(.heart), size: 22) in Swift").font(.system(size: 22)).foregroundStyle(p.text))),
            ([("FAIconView", ty), ("(.", p.text), ("solid", kw), ("(.bolt)).faIcon(size: 30, color: .", p.text), ("green", kw), (")", p.text)],
             AnyView(HStack(spacing: 14) { FAIconView(.solid(.bolt)); FAIconView(.solid(.leaf)); FAIconView(.solid(.fire)) }.faIcon(size: 30, color: .green))),
        ]
        VStack(spacing: 0) {
            ForEach(Array(rows.enumerated()), id: \.offset) { i, row in
                HStack {
                    CodeLine(p: p, parts: row.0).frame(width: 760, alignment: .leading)
                    Spacer()
                    row.1.frame(width: 300, alignment: .leading)
                }
                .padding(.horizontal, 32).frame(height: 76)
                if i < rows.count - 1 { Rectangle().fill(p.stroke).frame(height: 1) }
            }
        }
        .background(p.card, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(p.stroke))
        .padding(4)
        .frame(width: 1152)
    }
}

@MainActor func save(_ view: some View, _ name: String) {
    let r = ImageRenderer(content: view); r.scale = 2
    let rep = NSBitmapImageRep(cgImage: r.cgImage!)
    try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1] + "/" + name))
}
await MainActor.run {
    for dark in [false, true] {
        let p = Palette(dark: dark)
        save(Banner(p: p), "banner-\(dark ? "dark" : "light").png")
        save(Showcase(p: p), "swiftui-\(dark ? "dark" : "light").png")
    }
}
