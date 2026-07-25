import SwiftUI
import FirebaseCore

@main
struct jengaPartyEditionApp: App {
    init() {
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            PartyRootView()
        }
    }
}
