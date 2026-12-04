import FontAwesomeSwift
import SwiftUI

/// All icons of one style, searchable by name and label.
struct IconGalleryView: View {
    @State private var style: FA.Style = .solid
    @State private var query = ""
    @State private var selected: FA.Icon?

    private var icons: [FA.Icon] {
        let all = FA.Icon.all.filter { $0.style == style }
        guard !query.isEmpty else { return all }
        return all.filter { $0.name.localizedCaseInsensitiveContains(query) || $0.label.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 72), spacing: 12)], spacing: 16) {
                    ForEach(icons, id: \.self) { icon in
                        Button { selected = icon } label: {
                            VStack(spacing: 6) {
                                FAIconView(icon)
                                    .frame(height: 32)
                                Text(icon.name)
                                    .font(.caption2)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.center)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity, minHeight: 72)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(icon.label)
                    }
                }
                .faIcon(size: 26, color: .primary)
                .padding()
            }
            .navigationTitle("Font Awesome \(FA.fontAwesomeVersion)")
            .searchable(text: $query, prompt: "Search \(icons.count) icons")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Picker("Style", selection: $style) {
                        ForEach(FA.Style.allCases, id: \.self) { Text($0.rawValue.capitalized).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    .frame(maxWidth: 280)
                }
            }
            .sheet(item: $selected) { icon in
                IconDetailView(icon: icon)
                    .presentationDetents([.medium])
            }
        }
    }
}

extension FA.Icon: @retroactive Identifiable {
    public var id: String { description }
}

private struct IconDetailView: View {
    let icon: FA.Icon

    private var swiftName: String {
        let parts = icon.name.split(separator: "-")
        return parts.enumerated().map { $0.offset == 0 ? String($0.element) : $0.element.prefix(1).uppercased() + $0.element.dropFirst() }.joined()
    }

    var body: some View {
        VStack(spacing: 20) {
            Text(fa: icon, size: 72)
                .foregroundStyle(.tint)
            Text(icon.label).font(.title2.bold())
            VStack(alignment: .leading, spacing: 8) {
                Text("Text(fa: .\(icon.style.rawValue)(.\(swiftName)))")
                Text("Image(fa: .\(icon.style.rawValue)(.\(swiftName)), size: 24)")
                Text("FA.Icon(name: \"\(icon.name)\")")
            }
            .font(.system(.footnote, design: .monospaced))
            .textSelection(.enabled)
            .padding()
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
            Text(String(format: "U+%04X", icon.unicode))
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
