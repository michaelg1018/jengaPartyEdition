import SwiftUI

struct LobbyGuestView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 9) {
                    Circle().fill(JColor.green).frame(width: 9, height: 9)
                    Text("CONNECTED · party KZ7Q").font(jFont(12)).foregroundColor(JColor.green)
                }

                Text("You're in!").font(jFont(22, .bold)).foregroundColor(.white).padding(.top, 14)
                Text("4 players in the room").font(jFont(13)).foregroundColor(JColor.textSecondary).padding(.top, 2)

                VStack(spacing: 9) {
                    PlayerRow(icon: "🎩", name: "Maya", isHost: true)
                    PlayerRow(icon: "🚀", name: "Leo")
                    PlayerRow(icon: "🐱", name: "Priya")
                    PlayerRow(icon: "🌮", name: "Sam", isYou: true)
                }
                .padding(.top, 14)

                Spacer()

                VStack(spacing: 10) {
                    Text("Waiting for host to start…").font(jFont(15)).foregroundColor(JColor.textSecondary)
                        .frame(maxWidth: .infinity)
                    Text("You're Ready ✓").font(jFont(17, .bold)).foregroundColor(Color(hex: "06301a"))
                        .frame(maxWidth: .infinity).padding(14)
                        .background(RoundedRectangle(cornerRadius: 16).fill(JColor.green))
                        .onTapGesture { flow.show(.waiting) }
                }
            }
            .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 20)
        }
    }
}

#Preview {
    LobbyGuestView()
        .environmentObject(PartyFlow())
}
