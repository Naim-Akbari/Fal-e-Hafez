import SwiftUI

@main
struct FaleHafizApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.layoutDirection, .rightToLeft)
                .preferredColorScheme(.dark) // Better contrast on wood background
        }
    }
}
