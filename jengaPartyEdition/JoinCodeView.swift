//
//  Jenga: Party Edition
//  JoinCodeView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct JoinCodeView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var manager: GameManager
    
    @State private var code: String = ""
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(spacing: 0) {
                BackHeader(title: "Join a Party")
                
                Spacer()
                
                Text("Enter the host's code").font(jFont(15)).foregroundColor(Color(hex: "9a9aa8"))
                
                HStack(spacing: 11) {
                    ForEach(0..<4, id: \.self) { index in
                        let character = getCharacter(at: index)
                        codeBox(character.text, filled: character.isFilled)
                    }
                }
                .padding(.top, 18)
                .overlay(
                    // Simple invisible TextField over the boxes
                    TextField("", text: $code)
                        .focused($isTextFieldFocused)
                        .keyboardType(.asciiCapable)
                        .autocapitalization(.allCharacters)
                        .disableAutocorrection(true)
                        .foregroundColor(.clear) // Hide raw text
                        .accentColor(.clear)      // Hide cursor
                        // Modern iOS 17+ onChange syntax
                        .onChange(of: code) { _, newValue in
                            // Filter input safely without triggering re-evaluation loops
                            if newValue.count > 4 {
                                code = String(newValue.prefix(4)).uppercased()
                            } else {
                                code = newValue.uppercased()
                            }
                        }
                )
                .contentShape(Rectangle())
                .onTapGesture {
                    isTextFieldFocused = true
                }
                
                // status message or error message
                if let error = manager.errorMessage {
                    Text(error)
                        .font(jFont(13))
                        .foregroundColor(JColor.pink)
                        .padding(.top, 18)
                } else if !code.isEmpty {
                    Text("Connecting to “\(code)…” online…")
                        .font(jFont(13))
                        .foregroundColor(JColor.textMuted)
                        .padding(.top, 18)
                } else {
                    Text(" ")
                        .font(jFont(13))
                        .padding(.top, 18)
                }
                Spacer()
                
                //join room action
                ChunkyButton(
                    title: "Join Party ›",
                    color: JColor.cyan,
                    shadow: JColor.cyanShadow,
                    textColor: JColor.cyanDark,
                    action: {
                        guard code.count == 4 else { return }
                        manager.joinRoom(code: code)
                        flow.show(.guestLobby)
                    }
                )
                .opacity(code.count == 4 ? 1.0 : 0.5) // Dim button until 4 letters entered
                .disabled(code.count != 4)
            }
            .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 24)
        }
    }

    // Helper to determine letter and state for each box
    private func getCharacter(at index: Int) -> (text: String, isFilled: Bool) {
        let codeArray = Array(code)
        if index < codeArray.count {
            return (String(codeArray[index]), true)
        } else if index == codeArray.count {
            return ("▌", false) // Blinking cursor style for active box
        } else {
            return ("", false)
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
        .environmentObject(GameManager())
        
}
