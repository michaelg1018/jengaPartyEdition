import SwiftUI

struct DarePopupView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()
            Color.black.opacity(0.72).ignoresSafeArea()

            VStack(spacing: 0) {
                Text("— DARE! —").font(jFont(13, .bold)).tracking(4).foregroundColor(JColor.yellow)

                Text("🏃 Active").font(jFont(12)).foregroundColor(Color(hex: "1f9d57"))
                    .padding(.horizontal, 12).padding(.vertical, 5)
                    .background(Capsule().fill(Color(hex: "e6fbef")))
                    .padding(.top, 14)

                Text("Do 10\njumping jacks!").font(jFont(30, .bold)).foregroundColor(.white)
                    .multilineTextAlignment(.center).padding(.top, 16)

                ZStack {
                    Circle().stroke(JColor.card2, lineWidth: 5)
                    Circle().trim(from: 0, to: 0.5).stroke(JColor.yellow, lineWidth: 5).rotationEffect(.degrees(-90))
                    Text("15").font(jFont(24, .bold)).foregroundColor(.white)
                }
                .frame(width: 84, height: 84).padding(.top, 20)

                Text("seconds left").font(jFont(11)).foregroundColor(Color(hex: "7a7a88")).padding(.top, 8)

                ChunkyButton(title: "Did it! ✓", color: JColor.green, shadow: JColor.greenShadow, textColor: Color(hex: "06301a"), action: { flow.show(.roundOver) })
                    .padding(.top, 20)

                Text("I pass 😬 — I'm out").font(jFont(14)).foregroundColor(JColor.pinkLight).padding(.top, 10)
                    .onTapGesture { flow.show(.spectator) }
            }
            .padding(24)
            .background(RoundedRectangle(cornerRadius: 24).fill(Color(hex: "1c1c27"))
                .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color(hex: "2a2a38"), lineWidth: 1)))
            .padding(.horizontal, 22)
        }
    }
}

#Preview {
    DarePopupView()
        .environmentObject(PartyFlow())
}
