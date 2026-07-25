import SwiftUI
import FirebaseCore
import FirebaseFirestore

struct DareCustomView: View {
    //Emoji, DareText, isDefault Tag, is added to pool(not stored to db), is timed.
    @State private var customDares: [(String, String, String, Bool, Bool)] = [("","test","Custom",false, false)]
    @State private var defaultDares: [(String, String, String, Bool, Bool)] = []
    
    @State private var customEmoji: String = ""
    @State private var customDareTxt: String = ""
    
    @State private var showTimedAlert = false
    @State private var pendingEmoji = ""
    @State private var pendingDare = ""
    
    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                BackHeader(title: "Dares")

                SegBar(options: ["Custom Library", "Current Pool"], activeIndex: 0).padding(.top, 16)

                VStack(spacing: 9) {
                    ForEach(customDares, id: \.1) { d in
                        HStack(spacing: 11) {
                            Text(d.0).frame(width: 34, height: 34)
                                .background(RoundedRectangle(cornerRadius: 10).fill(JColor.card2))
                            VStack(alignment: .leading, spacing: 4) {
                                Text(d.1).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                                    
                                Text(d.2)
                                    .font(jFont(10, .bold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 7)
                                    .padding(.vertical, 3)
                                    .background(Capsule().fill(d.2 == "Custom" ? Color(hex: "ff2d78") : Color(hex: "2d78ff")))
                            }
                
                            Spacer()
                            TogglePill(on: .constant(d.3))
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
                    TextField("+", text: $customEmoji)
                        .font(.system(size: 20))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .frame(width: 34, height: 34)
                        .background(RoundedRectangle(cornerRadius: 10).fill(JColor.card2))
                        .onChange(of: customEmoji) {
                            if customEmoji.count > 1 {
                                customEmoji = String(customEmoji.suffix(1))
                            }
                        }
                    
                    Text("Add your own dare…").font(jFont(14, .medium)).foregroundColor(Color(hex: "7a7a88"))
                    Spacer()
                    Text("Add")
                        .font(jFont(14, .bold)).foregroundColor(JColor.cyanDark)
                        .padding(.horizontal, 13).padding(.vertical, 7)
                        .background(RoundedRectangle(cornerRadius: 10).fill(JColor.cyan))
                        .onTapGesture {
                            guard !customEmoji.isEmpty && !customDareTxt.isEmpty else { return }
                            pendingEmoji = customEmoji
                            pendingDare = customDareTxt
                            showTimedAlert = true
                        }
                        .alert("Is this dare timed?", isPresented: $showTimedAlert) {
                            Button("Yes") { addDareToDB(isTimed: true) }
                            Button("No") { addDareToDB(isTimed: false) }
                            Button("Cancel", role: .cancel) { }
                        } message: {
                            Text("Should this dare have a time limit?")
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
    
    private func addDareToDB(isTimed:Bool) {
        customDares.append((customEmoji, customDareTxt, "Custom", false, isTimed))
        
    }
}

#Preview {
    DareCustomView()
        .environmentObject(PartyFlow())
}
