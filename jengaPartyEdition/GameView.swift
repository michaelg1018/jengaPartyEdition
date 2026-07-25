import SwiftUI

struct GameView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Text("Round \(gameState.round)").font(jFont(13)).foregroundColor(JColor.textSecondary)
                    Spacer()
                    HStack(spacing: 6) {
                        ForEach(gameState.players.prefix(4), id: \.self) { name in
                            playerChip(String(name.prefix(1)), JColor.purple, .white, active: name == gameState.currentPlayer)
                        }
                    }
                }

                Spacer()

                TowerView2D(pulled: gameState.blocksPulled)

                Spacer()

                VStack(spacing: 2) {
                    Text("Your turn, \(gameState.currentPlayer)!").font(jFont(22, .bold)).foregroundColor(.white)
                    Text("Pick a block, then place your phone")
                        .font(jFont(13)).foregroundColor(JColor.textSecondary)
                }

                HStack(spacing: 10) {
                    Text("Tower:").font(jFont(13)).foregroundColor(JColor.textSecondary)
                    SliderTrack(fraction: .constant(0.62), color: JColor.yellow)
                    Text("Wobbly").font(jFont(12, .bold)).foregroundColor(JColor.yellow)
                }
                .padding(.horizontal, 14).padding(.vertical, 10)
                .background(RoundedRectangle(cornerRadius: 13).fill(JColor.card))
                .padding(.top, 16)

                ChunkyButton(title: "Pull a Block ▸", action: { flow.show(.pull) })
                    .padding(.top, 10)
            }
            .padding(.horizontal, 18)
            .padding(.top, 12)
            .padding(.bottom, 20)
        }
    }

    private func playerChip(_ letter: String, _ bg: Color, _ fg: Color, active: Bool) -> some View {
        Text(letter)
            .font(jFont(13, .bold))
            .foregroundColor(fg)
            .frame(width: 30, height: 30)
            .background(RoundedRectangle(cornerRadius: 9).fill(bg))
            .opacity(active ? 1 : 0.4)
            .overlay(
                RoundedRectangle(cornerRadius: 9)
                    .stroke(Color.white, lineWidth: active ? 2 : 0)
            )
    }
}

#Preview {
    GameView()
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
}
