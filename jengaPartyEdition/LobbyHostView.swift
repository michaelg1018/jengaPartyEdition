import SwiftUI

struct LobbyHostView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 9) {
                    Circle().fill(JColor.green).frame(width: 9, height: 9)
                    Text("ONLINE · share to invite").font(jFont(12)).foregroundColor(JColor.green)
                }

                VStack(alignment: .leading, spacing: 0) {
                    Text("Party code").font(jFont(12, .medium)).foregroundColor(Color(hex: "8a8a99"))
                    Text("KZ7Q").font(jFont(42, .bold)).tracking(7).foregroundColor(.white)
                    Text("tap to copy ⧉").font(jFont(13)).foregroundColor(JColor.cyan)
                }
                .padding(.top, 8)

                Text("4 players in the room").font(jFont(13)).foregroundColor(JColor.textSecondary)
                    .padding(.top, 18).padding(.bottom, 10)

                VStack(spacing: 9) {
                    PlayerRow(icon: "🎩", name: "Maya", isHost: true, isYou: true)
                    PlayerRow(icon: "🚀", name: "Leo")
                    PlayerRow(icon: "🐱", name: "Priya")
                    PlayerRow(icon: "🌮", name: "Sam")
                }

                Spacer()

                VStack(spacing: 10) {
                    Text("Host picks rules & dares next")
                        .font(jFont(13)).foregroundColor(JColor.textSecondary)
                        .frame(maxWidth: .infinity).padding(11)
                        .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card)
                            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color(hex: "2c2c3c"), lineWidth: 1)))
                    ChunkyButton(title: "Set Up Game ›", action: { flow.show(.gameSetup) })
                }
            }
            .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 20)
        }
    }
}

#Preview {
    LobbyHostView()
        .environmentObject(PartyFlow())
}
