//
//  Jenga: Party Edition
//  PartyRootView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct PartyRootView: View {
    @EnvironmentObject var manager: GameManager
    @StateObject private var flow = PartyFlow()
    @StateObject private var settings = PartySettings()
    @StateObject private var gameState = GameState()

    var body: some View {
        NavigationStack(path: $flow.path) {
            TitleView()
                .toolbar(.hidden, for: .navigationBar)
                .navigationDestination(for: PartyScreen.self) { screen in
                    destination(screen)
                        .toolbar(.hidden, for: .navigationBar)
                }
        }
        .environmentObject(flow)
        .environmentObject(settings)
        .environmentObject(gameState)
        // the room's phase moves everyone to the same screen at the same time
        .onChange(of: manager.currentRoom?.gameState) { _, phase in
            switch phase {
            case "playing":
                flow.goTo(.game)
            case "roundOver":
                flow.goTo(.roundOver)
            case "results":
                flow.goTo(.results)
            default:
                break
            }
        }
    }

    @ViewBuilder
    private func destination(_ screen: PartyScreen) -> some View {
        switch screen {
        case .login: LoginView()
        case .home: HomeView()
        case .profile: ProfileView()
        case .leaderboard: LeaderboardView()
        case .settings: SettingsView()
        case .joinCode: JoinCodeView()
        case .hostLobby: LobbyHostView()
        case .guestLobby: LobbyGuestView()
        case .gameSetup: GameSetupView()
        case .dareCustom: DareCustomView()
        case .game: GameView()
        case .waiting: WaitingView()
        case .pull: PullView()
        case .darePopup: DarePopupView(dare: gameState.currentDare)
        case .roundOver: RoundOverView()
        case .nextRound: NextRoundView()
        case .spectator: SpectatorView()
        case .results: ResultsView()
        }
    }
}
