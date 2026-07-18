import SwiftUI

struct LoginView: View {
    @EnvironmentObject var flow: PartyFlow

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack(spacing: 9) {
                    Text("JENGA").font(jFont(26, .bold)).foregroundColor(.white)
                    Text("PARTY").font(jFont(10, .bold)).tracking(2)
                        .foregroundColor(JColor.cyanDark)
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(Capsule().fill(JColor.cyan))
                }
                .padding(.top, 4)

                SegBar(options: ["Log in", "Register"], activeIndex: 1).padding(.top, 22)

                fieldLabel("DISPLAY NAME")
                HStack {
                    (Text("Sam").foregroundColor(.white) + Text("|").foregroundColor(JColor.cyan))
                        .font(jFont(15))
                    Spacer()
                    Text("✓ available").font(jFont(11.5)).foregroundColor(JColor.green)
                }
                .padding(.horizontal, 14).padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(JColor.cyan, lineWidth: 1.5))

                fieldLabel("EMAIL")
                textField("sam@email.com")

                fieldLabel("PASSWORD")
                HStack {
                    Text("••••••••").font(jFont(15, .medium)).tracking(2).foregroundColor(Color(hex: "cfcfd6"))
                    Spacer()
                    Text("👁").font(.system(size: 14)).opacity(0.55)
                }
                .padding(.horizontal, 14).padding(.vertical, 12)
                .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))

                ChunkyButton(title: "Create Account", action: { flow.show(.home) }).padding(.top, 18)

                Button(action: { flow.show(.home) }) {
                    Text(" Sign in with Apple")
                        .font(jFont(15, .bold)).foregroundColor(.black)
                        .frame(maxWidth: .infinity).padding(.vertical, 13)
                        .background(RoundedRectangle(cornerRadius: 15).fill(Color.white))
                }
                .padding(.top, 11)

                Spacer()

                HStack(spacing: 7) {
                    Text("🔥").font(.system(size: 12))
                    Text("Accounts & data secured by Firebase").font(jFont(11))
                }
                .foregroundColor(Color(hex: "6a7a86"))
            }
            .padding(.horizontal, 22).padding(.top, 20).padding(.bottom, 22)
        }
    }

    private func fieldLabel(_ t: String) -> some View {
        Text(t).font(jFont(11)).tracking(1.5).foregroundColor(JColor.textMuted)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 14).padding(.bottom, 7)
    }

    private func textField(_ t: String) -> some View {
        Text(t).font(jFont(15, .medium)).foregroundColor(Color(hex: "cfcfd6"))
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 14).padding(.vertical, 12)
            .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
    }
}

#Preview {
    LoginView()
        .environmentObject(PartyFlow())
}
