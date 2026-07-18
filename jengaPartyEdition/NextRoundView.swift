import SwiftUI

struct NextRoundView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("ROUND 4").font(jFont(13, .bold)).tracking(3).foregroundColor(JColor.cyan)
                Text("Rebuilding…").font(jFont(25, .bold)).foregroundColor(.white).padding(.top, 5)

                Spacer()

                Text("First to 5 wins · Maya leads 3–2").font(jFont(13)).foregroundColor(JColor.textSecondary)

                Spacer()

                VStack(spacing: 13) {
                    ZStack {
                        Circle().stroke(JColor.card2, lineWidth: 4)
                        Circle().trim(from: 0, to: 0.7).stroke(JColor.cyan, lineWidth: 4).rotationEffect(.degrees(-90))
                        Text("3").font(jFont(22, .bold)).foregroundColor(.white)
                    }
                    .frame(width: 52, height: 52)

                    Text("I'm Ready").font(jFont(17, .bold)).foregroundColor(JColor.cyanDark)
                        .frame(maxWidth: .infinity).padding(14)
                        .background(RoundedRectangle(cornerRadius: 16).fill(JColor.cyan))
                        .onTapGesture { flow.show(.game) }
                }
            }
            .padding(.horizontal, 20).padding(.top, 40).padding(.bottom, 20)
        }
    }
}

#Preview {
    NextRoundView()
        .environmentObject(PartyFlow())
}
