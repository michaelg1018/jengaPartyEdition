import SwiftUI
import FirebaseCore

@main
struct jengaPartyEditionApp: App {

    @StateObject private var gameManager = GameManager()
    @StateObject private var partyFlow = PartyFlow()
    @StateObject private var dareService = DareService()
    
    init() {
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            PartyRootView()
                .environmentObject(gameManager)
                .environmentObject(partyFlow)
                .environmentObject(dareService)
        }
    }
}
