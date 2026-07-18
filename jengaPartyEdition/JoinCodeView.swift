import SwiftUI

struct JoinCodeView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(spacing: 0) {
                BackHeader(title: "Join a Party")

                Spacer()

                Text("Enter the host's code").font(jFont(15)).foregroundColor(Color(hex: "9a9aa8"))

                HStack(spacing: 11) {
                    codeBox("K", filled: true)
                    codeBox("Z", filled: true)
                    codeBox("R", filled: true)
                    codeBox("▌", filled: false)
                }
                .padding(.top, 18)

                Text("Connecting to “KZR…” online…").font(jFont(13)).foregroundColor(JColor.textMuted).padding(.top, 18)

                Spacer()

                ChunkyButton(title: "Join Party ›", color: JColor.cyan, shadow: JColor.cyanShadow, textColor: JColor.cyanDark, action: { flow.show(.guestLobby) })
            }
            .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 24)
        }
    }

    private func codeBox(_ ch: String, filled: Bool) -> some View {
        Text(ch)
            .font(jFont(32, .bold))
            .foregroundColor(filled ? .white : JColor.cyan)
            .frame(width: 58, height: 70)
            .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(JColor.cyan, lineWidth: 2))
    }
}

#Preview {
    JoinCodeView()
        .environmentObject(PartyFlow())
}
