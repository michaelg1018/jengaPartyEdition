import SwiftUI

struct DareCustomView: View {
//    private let dares: [(String, String, String, Bool)] = [
//        ("🏃", "Do 10 jumping jacks", "Active", true),
//        ("🎤", "Sing the chorus of any song", "Musical", true),
//        ("🎭", "Talk in an accent till your next turn", "Silly", true),
//        ("📸", "Let the group pick your selfie pose", "Social", false)
//    ]
    @EnvironmentObject var dareService: DareService
    @State private var newDareText = ""
    @State private var newDareHasTimer = true

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                BackHeader(title: "Dares")

                SegBar(options: ["Library", "Added · 3"], activeIndex: 0).padding(.top, 16)

                VStack(spacing: 9) {
                    ForEach(dareService.dares) { d in
                        HStack(spacing: 11) {
                            Text(d.emoji).frame(width: 34, height: 34)
                                .background(RoundedRectangle(cornerRadius: 10).fill(JColor.card2))
                            VStack(alignment: .leading, spacing: 2) {
                                Text(d.dare).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                                Text(d.subtext).font(jFont(11, .medium)).foregroundColor(Color(hex: "7a7a88"))
                            }
                            Spacer()
                            if d.subtext == "Custom" {
                                Image(systemName: "trash")
                                    .foregroundColor(Color(hex: "7a7a88"))
                                    .onTapGesture { dareService.deleteDare(d) }
                            }
                        }
                        .padding(.horizontal, 13).padding(.vertical, 12)
                        .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card))
                    }
                }
                .padding(.top, 14)

                Spacer()

                HStack(spacing: 7) {
                    Text("☁").font(.system(size: 12))
                    Text("Your custom dares save to your account (Firebase)").font(jFont(11))
                }
                .foregroundColor(Color(hex: "6a7a86")).frame(maxWidth: .infinity).padding(.bottom, 10)

                HStack(spacing: 9) {
                    Text("Add your own dare…").font(jFont(14, .medium)).foregroundColor(Color(hex: "7a7a88"))
                    Spacer()
                    Text("Add").font(jFont(14, .bold)).foregroundColor(JColor.cyanDark)
                        .padding(.horizontal, 13).padding(.vertical, 7)
                        .background(RoundedRectangle(cornerRadius: 10).fill(JColor.cyan))
                        .onTapGesture {
                            guard !newDareText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                            dareService.addDare(newDareText, hasTimer: newDareHasTimer)
                            newDareText = ""
                        }
                }
                .padding(.horizontal, 13).padding(.vertical, 11)
                .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card)
                    .overlay(RoundedRectangle(cornerRadius: 14)
                        .stroke(Color(hex: "3a3a4a"), style: StrokeStyle(lineWidth: 1.5, dash: [4]))))
            }
            .padding(.horizontal, 18).padding(.top, 16).padding(.bottom, 20)
        }
    }
}

#Preview {
    DareCustomView()
        .environmentObject(PartyFlow())
        .environmentObject(DareService())
}
