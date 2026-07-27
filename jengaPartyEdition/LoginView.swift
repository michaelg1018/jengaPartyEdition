import SwiftUI
import FirebaseAuth

struct LoginView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var profileService: ProfileService
    
    @State private var isRegisterMode = true
    @State private var displayName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage: String?
    @State private var isLoading = false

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

                SegBar(
                    options: ["Log in", "Register"],
                    activeIndex: isRegisterMode ? 1 : 0,
                    onSelect: { index in isRegisterMode = (index == 1) }
                )
                .padding(.top, 22)

                if isRegisterMode{
                    fieldLabel("DISPLAY NAME")
                    TextField("Sam", text: $displayName)
                        .font(jFont(15))
                        .foregroundColor(.white)
                        .padding(.horizontal, 14).padding(.vertical, 12)
                        .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(JColor.cyan, lineWidth: 1.5))
//                    HStack {
//                        (Text("Sam").foregroundColor(.white) + Text("|").foregroundColor(JColor.cyan))
//                            .font(jFont(15))
//                        Spacer()
//                        Text("✓ available").font(jFont(11.5)).foregroundColor(JColor.green)
//                    }
//                    .padding(.horizontal, 14).padding(.vertical, 12)
//                    .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
//                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(JColor.cyan, lineWidth: 1.5))
                }
                    
                fieldLabel("EMAIL")
                TextField("sam@email.com", text: $email)
                    .font(jFont(15, .medium))
                    .foregroundColor(Color(hex: "cfcfd6"))
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .padding(.horizontal, 14).padding(.vertical, 12)
                    .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))

                fieldLabel("PASSWORD")
                SecureField("••••••••", text: $password)
                    .font(jFont(15, .medium))
                    .foregroundColor(Color(hex: "cfcfd6"))
                    .padding(.horizontal, 14).padding(.vertical, 12)
                    .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
                
//                HStack {
//                    Text("••••••••").font(jFont(15, .medium)).tracking(2).foregroundColor(Color(hex: "cfcfd6"))
//                    Spacer()
//                    Text("👁").font(.system(size: 14)).opacity(0.55)
//                }
//                .padding(.horizontal, 14).padding(.vertical, 12)
//                .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
                
                if let errorMessage {
                    Text(errorMessage)
                        .font(jFont(12))
                        .foregroundColor(Color.red)
                        .padding(.top, 8)
                }

                ChunkyButton(
                    title: isLoading ? "Please wait..." : (isRegisterMode ? "Create Account" : "Log In"),
                    action: { handleAuth() })
                .padding(.top, 18)
                .disabled(isLoading)

//                Button(action: { flow.show(.home) }) {
//                    Text(" Sign in with Apple")
//                        .font(jFont(15, .bold)).foregroundColor(.black)
//                        .frame(maxWidth: .infinity).padding(.vertical, 13)
//                        .background(RoundedRectangle(cornerRadius: 15).fill(Color.white))
//                }
//                .padding(.top, 11)

                Spacer()

                HStack(spacing: 7) {
                    Text("🔥").font(.system(size: 12))
                    Text("Accounts & data secured by Firebase").font(jFont(11))
                }
                .foregroundColor(Color(hex: "6a7a86"))
            }
            .padding(.horizontal, 22).padding(.top, 20).padding(.bottom, 22)
        }
        .onAppear {
            // if firebase still has us signed in, skip the login and go home
            if Auth.auth().currentUser != nil {
                profileService.fetchProfile()
                flow.goHome()
            }
        }
    }

    private func fieldLabel(_ t: String) -> some View {
        Text(t).font(jFont(11)).tracking(1.5).foregroundColor(JColor.textMuted)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 14).padding(.bottom, 7)
    }

//    private func textField(_ t: String) -> some View {
//        Text(t).font(jFont(15, .medium)).foregroundColor(Color(hex: "cfcfd6"))
//            .frame(maxWidth: .infinity, alignment: .leading)
//            .padding(.horizontal, 14).padding(.vertical, 12)
//            .background(RoundedRectangle(cornerRadius: 12).fill(JColor.card))
//    }
    
    private func handleAuth(){
        errorMessage = nil
        isLoading = true
        
        if isRegisterMode{
            Auth.auth().createUser(withEmail: email, password: password) { result, error in
                isLoading = false
                if let error {
                    errorMessage = error.localizedDescription
                    return
                }
                let changeRequest = result?.user.createProfileChangeRequest()
                changeRequest?.displayName = displayName
                changeRequest?.commitChanges { _ in
                    profileService.createProfileIfNeeded(name: displayName)
                    flow.show(.home)
                }
            }
        } else {
            Auth.auth().signIn(withEmail: email, password: password) { result, error in
                isLoading = false
                if let error {
                    errorMessage = error.localizedDescription
                    return
                }
                profileService.fetchProfile()
                flow.show(.home)
            }
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(PartyFlow())
        .environmentObject(ProfileService())
}
