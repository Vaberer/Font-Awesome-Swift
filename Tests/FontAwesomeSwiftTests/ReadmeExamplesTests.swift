#if canImport(UIKit)
import SwiftUI
import Testing
import UIKit
@testable import FontAwesomeSwift

/// The code from README.md, so the documentation keeps compiling.
@MainActor
@Suite("README examples")
struct ReadmeExamplesTests {

    @Test func swiftUIExamples() {
        let views: [any View] = [
            Text(fa: .solid(.house)),
            Text(fa: .brands(.github), size: 28).foregroundStyle(.purple),
            Text("Follow me on \(fa: .brands(.github))"),
            Text("Made with \(fa: .solid(.heart)) in Swift"),
            Label("Settings", fa: .solid(.gear)),
            HStack {
                FAIconView(.solid(.bolt))
                FAIconView(.solid(.leaf))
            }
            .faIcon(size: 30, relativeTo: .title, color: .green),
            Image(fa: .brands(.swift), size: 28),
            Text("\u{f015}").font(.fontAwesome(.solid, size: 20)),
            Image(fa: .solid(.star), size: 28),
        ]
        #expect(views.count == 9)
        _ = Font.fontAwesome(.solid, size: 20)
    }

    @Test func iconExamples() {
        #expect(FA.Brands.fortyTwoGroup.rawValue == "42-group")
        let icon: FA.Icon = .solid(.house)
        #expect(icon.label == "House")
        #expect(FA.Icon(name: "home") == icon)
        #expect(FA.Icon(name: "star", style: .regular) == .regular(.star))
        #expect(FA.Icon.all.count > 2_000)
    }

    @Test func uiKitExamples() {
        _ = UIImage(icon: .brands(.twitter), size: CGSize(width: 35, height: 35))
        _ = UIImage(icon: .brands(.twitter), size: CGSize(width: 35, height: 35), textColor: .red, backgroundColor: .black)
        _ = UIImage(icon: .solid(.bell), size: CGSize(width: 24, height: 24)).withRenderingMode(.alwaysTemplate)
        let shadow = NSShadow()
        shadow.shadowOffset = CGSize(width: 0, height: 2)
        shadow.shadowBlurRadius = 3
        _ = UIImage(icon: .solid(.star), size: CGSize(width: 40, height: 40), textColor: .systemYellow, shadow: shadow)
        _ = UIImage(bgIcon: .regular(.square), bgTextColor: .white, topIcon: .brands(.twitter), topTextColor: .white, bgLarge: true)
        _ = UIImage(bgIcon: .solid(.camera), bgTextColor: .black, topIcon: .solid(.ban), topTextColor: .red, bgLarge: false)

        let label = UILabel()
        let imageView0 = UIImageView()
        imageView0.image = UIImage(icon: .solid(.bell), size: CGSize(width: 24, height: 24))
        label.setFAText(prefixText: "Follow me on ", icon: .brands(.github), postfixText: "", size: 17)
        label.faIcon = .brands(.github)
        label.faIcon = nil
        #expect(label.text == nil)
        label.setFAIcon(icon: .brands(.github), iconSize: 35)
        label.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!", size: 17)
        label.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!",
                        size: 17, iconSize: 25, iconColor: .systemBlue)
        label.setFAColor(color: .red)

        let button = UIButton(type: .system)
        button.setFAIcon(icon: .brands(.github), forState: .normal)
        button.setFAIcon(icon: .brands(.github), iconSize: 35, forState: .normal)
        button.setFAIcon(icon: nil, forState: .normal)
        button.setFAText(prefixText: "follow me on ", icon: .brands(.twitter), postfixText: ". Thanks!",
                         size: 17, forState: .normal, iconSize: 22, iconColor: .systemBlue)
        button.setFATitleColor(color: .red, forState: .normal)

        let barButtonItem = UIBarButtonItem()
        barButtonItem.faIcon = .solid(.bars)
        barButtonItem.setFAIcon(icon: .solid(.bars), iconSize: 28)

        let tabBarItem = UITabBarItem()
        tabBarItem.setFAIcon(icon: .solid(.house))
        tabBarItem.setFAIcon(icon: .solid(.house), textColor: .gray, selectedTextColor: .systemBlue)

        let segmentedControl = UISegmentedControl(items: ["a"])
        segmentedControl.setFAIcon(icon: .brands(.apple), forSegmentAtIndex: 0)

        let textField = UITextField()
        textField.setLeftViewFAIcon(icon: .solid(.magnifyingGlass))
        textField.setRightViewFAIcon(icon: .solid(.xmark), rightViewMode: .whileEditing, textColor: .gray)

        let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
        imageView.setFAIconWithName(icon: .brands(.github), textColor: .label)
        #expect(imageView.image != nil)

        let stepper = UIStepper()
        stepper.setFAIncrementImage(icon: .solid(.plus))
        stepper.setFADecrementImage(icon: .solid(.minus))

        let slider = UISlider()
        slider.setFAMinimumValueImage(icon: .solid(.volumeLow))
        slider.setFAMaximumValueImage(icon: .solid(.volumeHigh))

        let viewController = UIViewController()
        viewController.faTitle = .brands(.github)
        #expect(viewController.title == FA.Icon.brands(.github).text)
    }
}
#endif
