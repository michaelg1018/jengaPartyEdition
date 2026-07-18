import SwiftUI

struct RoundOverView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("💥").font(.system(size: 42))
                Text("TOWER DOWN").font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.pinkLight).padding(.top, 2)
                Text("Sam knocked it over!").font(jFont(25, .bold)).foregroundColor(.white)
                    .multilineTextAlignment(.center).padding(.top, 5)

                HStack(spacing: 11) {
                    Text("M").font(jFont(16, .bold)).foregroundColor(.white)
                        .frame(width: 38, height: 38).background(RoundedRectangle(cornerRadius: 11).fill(JColor.pink))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Maya placed the last block").font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                        Text("Round winner · +1 point").font(jFont(11.5, .medium)).foregroundColor(JColor.green)
                    }
                    Spacer()
                    Text("+1").font(jFont(20, .bold)).foregroundColor(JColor.green)
                }
                .padding(.horizontal, 14).padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 16).fill(JColor.card))
                .padding(.top, 20)

                HStack(spacing: 7) {
                    scoreBox("3", "Maya", JColor.yellow)
                    scoreBox("2", "Leo", JColor.textSecondary)
                    scoreBox("2", "Priya", JColor.textSecondary)
                    scoreBox("1", "Sam", JColor.textSecondary)
                }
                .padding(.top, 9)

                Spacer()

                ChunkyButton(title: "Next Round ›", action: { flow.show(.nextRound) })
            }
            .padding(.horizontal, 20).padding(.top, 40).padding(.bottom, 18)
        }
    }

    private func scoreBox(_ score: String, _ name: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(score).font(jFont(17, .bold)).foregroundColor(color)
            Text(name).font(jFont(10)).foregroundColor(JColor.textSecondary)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: 11).fill(JColor.card))
    }
}

#Preview {
    RoundOverView()
        .environmentObject(PartyFlow())
}
