import SwiftUI
import FirebaseCore
import FirebaseFirestore

struct DareCustomView: View {
//    private let dares: [(String, String, String, Bool)] = [
//        ("🏃", "Do 10 jumping jacks", "Active", true),
//        ("🎤", "Sing the chorus of any song", "Musical", true),
//        ("🎭", "Talk in an accent till your next turn", "Silly", true),
//        ("📸", "Let the group pick your selfie pose", "Social", false)
//    ]
    @EnvironmentObject var dareService: DareService
    
    @State private var activeTab = 0
    
//    @State private var newDareText = ""
//    @State private var newDareHasTimer = true

    //Emoji, DareText, isDefault Tag, is added to pool(not stored to db), is timed.
//    @State private var customDares: [(String, String, String, Bool, Bool)] = [("","test","Custom",false, false)]
//    @State private var defaultDares: [(String, String, String, Bool, Bool)] = []
    
    @State private var customEmoji: String = ""
    @State private var customDareText: String = ""
    
    @State private var showTimedAlert = false
    @State private var pendingEmoji = ""
    @State private var pendingDare = ""
    @State private var addDareError: String?
    
    @State private var pendingDeleteDare: Dare?
    @State private var showDeleteConfirm = false
    
    var displayedDares: [Dare] {
        if activeTab == 0 {
            return dareService.libraryDares.filter { $0.subtext == "Custom"}

        } else {
            return dareService.libraryDares
        }
    }
    
    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                BackHeader(title: "Dares")
                
                SegBar(
                    options: ["Custom Library", "All Dares"],
                    activeIndex: activeTab,
                    onSelect: { index in activeTab = index }
                )
                .padding(.top, 16)
                ScrollView {
                    VStack(spacing: 9) {
                        ForEach(displayedDares) { d in
                            HStack(spacing: 11) {
                                Text(d.emoji).frame(width: 34, height: 34)
                                    .background(RoundedRectangle(cornerRadius: 10).fill(JColor.card2))
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(d.dare).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                                    Text(d.subtext)
                                        .font(jFont(10, .bold))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 7)
                                        .padding(.vertical, 3)
                                        .background(Capsule().fill(d.subtext == "Custom" ? Color(hex: "ff2d78") : Color(hex: "2d78ff")))
                            }
                            Spacer()
                            if d.subtext == "Custom" {
                                Image(systemName: "trash")
                                    .foregroundColor(Color(hex: "7a7a88"))
                                    .onTapGesture {
                                        pendingDeleteDare = d
                                        showDeleteConfirm = true
                                    }
                            }
                        }
                        .padding(.horizontal, 13).padding(.vertical, 12)
                        .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card))
                    }
                }
                .padding(.top, 14)
            }
                Spacer()

                HStack(spacing: 7) {
                    Text("☁").font(.system(size: 12))
                    Text("Your custom dares save to your account (Firebase)").font(jFont(11))
                }
                .foregroundColor(Color(hex: "6a7a86")).frame(maxWidth: .infinity).padding(.bottom, 10)

                HStack(spacing: 9) {
                    ZStack {
                        if customEmoji.isEmpty {
                            Text("+")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                        }
                        
                        TextField("", text: $customEmoji)
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        }
                        .frame(width: 34, height: 34)
                        .background(RoundedRectangle(cornerRadius: 10).fill(JColor.card2))
                        .onChange(of: customEmoji) {
                        if customEmoji.count > 1 {
                            customEmoji = String(customEmoji.suffix(1))
                        }
                    }
                    
                    ZStack {
                        if customDareText.isEmpty {
                            Text("Add your own dare…")
                                .font(jFont(14, .medium))
                                .foregroundColor(Color(hex: "7a7a88"))
                        }
                        
                        TextField("", text: $customDareText)
                            .font(jFont(14, .medium))
                            .foregroundColor(.white)
                            .tint(.white)
                    }
                    
                    Spacer()
                    Text("Add")
                        .font(jFont(14, .bold)).foregroundColor(JColor.cyanDark)
                        .padding(.horizontal, 13).padding(.vertical, 7)
                        .background(RoundedRectangle(cornerRadius: 10).fill(JColor.cyan))
                        .onTapGesture {
                            guard !customEmoji.isEmpty && !customDareText.trimmingCharacters(in: .whitespaces).isEmpty else {
                                addDareError = customEmoji.isEmpty ? "Add an emoji first" : "Enter your dare text"
                                return
                            }
                            addDareError = nil
                            pendingEmoji = customEmoji
                            pendingDare = customDareText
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
            .onAppear {
                dareService.fetchLibraryDares()
            }
            
            // Delete confirmation of dare
            .alert("Delete this dare?", isPresented: $showDeleteConfirm, presenting: pendingDeleteDare) { dare in
                Button("Delete", role: .destructive) {
                    dareService.deleteDare(dare)
                }
                Button("Cancel", role: .cancel) { }
            } message: { dare in
                Text("\"\(dare.dare)\" will be permanently deleted and can't be undone.")
            }
        }
    }
    
    private func addDareToDB(isTimed:Bool) {
        print("added")
        dareService.addDare(pendingDare, hasTimer: isTimed, emoji: pendingEmoji, subtext: "Custom" )
        customEmoji = ""
        customDareText = ""
        pendingEmoji = ""
        pendingDare = ""
    }
}

#Preview {
    DareCustomView()
        .environmentObject(PartyFlow())
        .environmentObject(DareService())
}
