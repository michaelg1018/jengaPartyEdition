import SwiftUI
import FirebaseCore

@main
struct jengaPartyEditionApp: App {
    @StateObject private var gameManager = GameManager()
    @StateObject private var partyFlow = PartyFlow()
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            PartyRootView()
                .environmentObject(gameManager)
                .environmentObject(partyFlow)
        }
    }
}
