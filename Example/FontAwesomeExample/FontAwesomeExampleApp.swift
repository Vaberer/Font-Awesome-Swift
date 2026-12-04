import FontAwesomeSwift
import SwiftUI

@main
struct FontAwesomeExampleApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                IconGalleryView()
                    .tabItem { Label("Icons", fa: .solid(.tableCells)) }
                ExamplesView()
                    .tabItem { Label("Examples", fa: .solid(.code)) }
            }
        }
    }
}
