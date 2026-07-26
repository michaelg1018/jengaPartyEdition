import SwiftUI

struct ResultsView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState
    @EnvironmentObject var profileService: ProfileService // Profile sign-in information
    @EnvironmentObject var manager: GameManager // Player on THIS device
    
    @State private var hasRecordedResult = false // Guards for .onAppear potentially double counting result

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("🏆").font(.system(size: 50))
                Text("CHAMPION").font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.yellow).padding(.top, 4)

                Text(String(gameState.champion.prefix(1))).font(jFont(32, .bold)).foregroundColor(.white)
                    .frame(width: 74, height: 74)
                    .background(RoundedRectangle(cornerRadius: 22).fill(JColor.pink))
                    .padding(.top, 12)

                Text("\(gameState.champion) — Champion!").font(jFont(30, .bold)).foregroundColor(.white).padding(.top, 10)
                Text("First to \(gameState.pointsToWin) points 🏆").font(jFont(13)).foregroundColor(JColor.textSecondary).padding(.top, 2)

                VStack(spacing: 8) {
                    ForEach(Array(gameState.standings.enumerated()), id: \.element) { index, name in
                        HStack(spacing: 11) {
                            Text("\(index + 1)").font(jFont(14, .bold)).foregroundColor(Color(hex: "7a7a88")).frame(width: 24)
                            Text(String(name.prefix(1))).font(jFont(13, .bold)).foregroundColor(.white)
                                .frame(width: 30, height: 30).background(RoundedRectangle(cornerRadius: 9).fill(JColor.purple))
                            Text(name).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                            Spacer()
                            Text("\(gameState.scores[name] ?? 0)").font(jFont(14, .bold)).foregroundColor(JColor.yellow)
                        }
                        .padding(.horizontal, 13).padding(.vertical, 10)
                        .background(RoundedRectangle(cornerRadius: 13).fill(JColor.card))
                    }
                }
                .padding(.top, 18)

                Spacer()

                HStack(spacing: 10) {
                    Text("Home").font(jFont(15)).foregroundColor(Color(hex: "cfd0e0"))
                        .frame(maxWidth: .infinity).padding(14)
                        .background(RoundedRectangle(cornerRadius: 16).fill(JColor.card))
                        .onTapGesture { flow.restart() }
                    ChunkyButton(title: "Play Again ↺", action: {
                        // start a brand new game with the same players
                        gameState.startGame(players: gameState.players, pointsToWin: gameState.pointsToWin)
                        flow.show(.game)
                    })
                }
            }
            .padding(.horizontal, 20).padding(.top, 50).padding(.bottom, 22)
        }
        .onAppear {
            guard !hasRecordedResult else { return }  // Record ONCE (in case of background refresh)
            hasRecordedResult = true
            
            // Ensure winner name matches profile name on this device
            let didWin = gameState.champion == (manager.localPlayer?.name ?? "")
            profileService.recordGameResults(won: didWin)
        }
    }
}

#Preview {
    ResultsView()
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
        .environmentObject(ProfileService())
        .environmentObject(GameManager())
}
