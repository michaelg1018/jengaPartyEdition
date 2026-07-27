import SwiftUI

struct GameView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState
    @EnvironmentObject var manager: GameManager

    // show the pull ui when it's my turn (or single device with no room yet)
    private var showPull: Bool {
        manager.currentRoom == nil || manager.isMyTurn
    }

    // the player ids to show as chips up top
    private var chipIds: [String] {
        Array((manager.currentRoom?.turnOrder ?? []).prefix(4))
    }

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Text("Leave").font(jFont(13)).foregroundColor(JColor.pinkLight)
                        .onTapGesture {
                            manager.leaveRoom()
                            flow.goHome()
                        }
                    Text("Round \(manager.currentRoom?.round ?? 1)").font(jFont(13)).foregroundColor(JColor.textSecondary)
                    Spacer()
                    HStack(spacing: 6) {
                        ForEach(chipIds, id: \.self) { pid in
                            let p = manager.currentRoom?.players[pid]
                            playerChip(String((p?.name ?? "?").prefix(1)), JColor.purple, .white, active: pid == manager.currentRoom?.currentTurn)
                        }
                    }
                }

                Spacer()

                TowerView2D(pulled: gameState.blocksPulled)

                Spacer()

                VStack(spacing: 2) {
                    if showPull {
                        Text("Your turn!").font(jFont(22, .bold)).foregroundColor(.white)
                        Text("Pick a block, then place your phone")
                            .font(jFont(13)).foregroundColor(JColor.textSecondary)
                    } else {
                        Text("\(manager.currentTurnName) is pulling…").font(jFont(22, .bold)).foregroundColor(.white)
                        Text("hang tight, its not your turn yet")
                            .font(jFont(13)).foregroundColor(JColor.textSecondary)
                    }
                }

                HStack(spacing: 10) {
                    Text("Tower:").font(jFont(13)).foregroundColor(JColor.textSecondary)
                    SliderTrack(fraction: .constant(0.62), color: JColor.yellow)
                    Text("Wobbly").font(jFont(12, .bold)).foregroundColor(JColor.yellow)
                }
                .padding(.horizontal, 14).padding(.vertical, 10)
                .background(RoundedRectangle(cornerRadius: 13).fill(JColor.card))
                .padding(.top, 16)

                if showPull {
                    ChunkyButton(title: "Pull a Block ▸", action: { flow.show(.pull) })
                        .padding(.top, 10)
                }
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
        .environmentObject(GameManager())
}
