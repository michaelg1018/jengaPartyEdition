import SwiftUI

struct GameSetupView: View {
    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                BackHeader(title: "Game Setup")

                setupBlock("Win condition",
                           SegBar(options: ["Survivor · to 5", "Elimination"], activeIndex: 0))
                setupBlock("Points to win",
                           SegBar(options: ["3", "5", "7"], activeIndex: 1, activeColor: JColor.cyan, activeText: JColor.cyanDark))
                setupBlock("Turn timer",
                           SegBar(options: ["Off", "30s", "60s"], activeIndex: 1, activeColor: JColor.cyan, activeText: JColor.cyanDark))

                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Customize Dares").font(jFont(14.5)).foregroundColor(JColor.yellow)
                        Text("12 dares active").font(jFont(11, .medium)).foregroundColor(Color(hex: "7a7a88"))
                    }
                    Spacer()
                    Text("›").font(jFont(18, .bold)).foregroundColor(JColor.yellow)
                }
                .padding(.horizontal, 15).padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(JColor.yellow, lineWidth: 1.5)))
                .padding(.top, 16)

                Spacer()

                ChunkyButton(title: "Start Game ›")
            }
            .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 18)
        }
    }

    private func setupBlock<V: View>(_ title: String, _ control: V) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title).font(jFont(13)).foregroundColor(JColor.textSecondary)
            control
        }
        .padding(.top, 14)
    }
}

#Preview {
    GameSetupView()
}
