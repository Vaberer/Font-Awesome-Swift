import FontAwesomeSwift
import SwiftUI
import UIKit

/// SwiftUI and UIKit examples, the same ones as in the README.
struct ExamplesView: View {
    @State private var liked = false

    var body: some View {
        NavigationStack {
            List {
                Section("SwiftUI") {
                    HStack(spacing: 16) {
                        Text(fa: .solid(.house))
                        Text(fa: .regular(.star), size: 24)
                        Text(fa: .brands(.github), size: 28)
                            .foregroundStyle(.purple)
                        Image(fa: .brands(.swift), size: 28)
                            .foregroundStyle(.orange)
                    }

                    Text("Follow me on \(fa: .brands(.github)) and \(fa: .brands(.linkedin))")

                    Label("Settings", fa: .solid(.gear))

                    HStack(spacing: 16) {
                        FAIconView(.solid(.bolt))
                        FAIconView(.solid(.leaf))
                        FAIconView(.solid(.fire))
                    }
                    .faIcon(size: 30, relativeTo: .title, color: .green)

                    Button {
                        liked.toggle()
                    } label: {
                        Label(liked ? "Liked" : "Like", fa: liked ? .solid(.heart) : .regular(.heart))
                    }
                    .foregroundStyle(.pink)
                }

                Section("UIKit") {
                    UIKitExample()
                        .frame(height: 140)
                }
            }
            .navigationTitle("Examples")
        }
    }
}

/// UILabel, UIButton and a stacked UIImage from the UIKit extensions.
private struct UIKitExample: UIViewRepresentable {
    func makeUIView(context: Context) -> UIStackView {
        let label = UILabel()
        label.setFAText(prefixText: "Made with ", icon: .solid(.heart), postfixText: " in Swift", size: 17)
        label.setFAColor(color: .systemRed)

        let button = UIButton(type: .system)
        button.setFAText(prefixText: "", icon: .brands(.github), postfixText: "  Star on GitHub", size: 17, iconSize: 22)

        let image = UIImageView(image: UIImage(bgIcon: .solid(.circle), bgTextColor: .systemBlue,
                                               topIcon: .brands(.apple), topTextColor: .white,
                                               bgLarge: true, size: CGSize(width: 22, height: 22)))
        image.contentMode = .center

        let stack = UIStackView(arrangedSubviews: [label, button, image])
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        return stack
    }

    func updateUIView(_ uiView: UIStackView, context: Context) {}
}
