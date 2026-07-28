//
//  Jenga: Party Edition
//  PartyFlow.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

enum PartyScreen: Hashable {
    case login
    case home
    case profile
    case leaderboard
    case settings
    case joinCode
    case hostLobby
    case guestLobby
    case gameSetup
    case dareCustom
    case game
    case waiting
    case pull
    case darePopup
    case roundOver
    case nextRound
    case spectator
    case results
    // case howToPlay // for how to play screen
}

final class PartyFlow: ObservableObject {
    @Published var path: [PartyScreen] = []

    func show(_ screen: PartyScreen) {
        path.append(screen)
    }

    func back() {
        if !path.isEmpty {
            path.removeLast()
        }
    }

    func restart() {
        path.removeAll()
    }

    // jump back to the home screen
    func goHome() {
        path = [.home]
    }

    // jump to a single screen, clearing whatever was stacked
    func goTo(_ screen: PartyScreen) {
        path = [screen]
    }
}
