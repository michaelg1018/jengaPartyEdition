//
//  Jenga: Party Edition
//  jengaPartyEditionApp.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI
import FirebaseCore

@main
struct jengaPartyEditionApp: App {

    @StateObject private var gameManager = GameManager()
    @StateObject private var partyFlow = PartyFlow()
    @StateObject private var dareService = DareService()
    @StateObject private var profileService = ProfileService()
    
    init() {
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            PartyRootView()
                .environmentObject(gameManager)
                .environmentObject(partyFlow)
                .environmentObject(dareService)
                .environmentObject(profileService)
        }
    }
}
