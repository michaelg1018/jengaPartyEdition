import SwiftUI

struct ResultsView: View {
    @EnvironmentObject var flow: PartyFlow
    private let standings: [(String, String)] = [("2nd", "Priya"), ("3rd", "Leo"), ("4th", "Sam")]

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("🏆").font(.system(size: 50))
                Text("CHAMPION").font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.yellow).padding(.top, 4)

                Text("M").font(jFont(32, .bold)).foregroundColor(.white)
                    .frame(width: 74, height: 74)
                    .background(RoundedRectangle(cornerRadius: 22).fill(JColor.pink))
                    .padding(.top, 12)

                Text("Maya — Champion!").font(jFont(30, .bold)).foregroundColor(.white).padding(.top, 10)
                Text("First to 5 points over 4 rounds 🏆").font(jFont(13)).foregroundColor(JColor.textSecondary).padding(.top, 2)

                VStack(spacing: 8) {
                    ForEach(standings, id: \.1) { s in
                        HStack(spacing: 11) {
                            Text(s.0).font(jFont(14, .bold)).foregroundColor(Color(hex: "7a7a88")).frame(width: 24)
                            Text(String(s.1.prefix(1))).font(jFont(13, .bold)).foregroundColor(.white)
                                .frame(width: 30, height: 30).background(RoundedRectangle(cornerRadius: 9).fill(JColor.purple))
                            Text(s.1).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                            Spacer()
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
                    ChunkyButton(title: "Play Again ↺", action: { flow.show(.game) })
                }
            }
            .padding(.horizontal, 20).padding(.top, 50).padding(.bottom, 22)
        }
    }
}

#Preview {
    ResultsView()
        .environmentObject(PartyFlow())
}
