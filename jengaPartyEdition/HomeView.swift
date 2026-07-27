//
//  Jenga: Party Edition
//  HomeView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var manager: GameManager
    @EnvironmentObject var dareService: DareService
    @EnvironmentObject var profileService: ProfileService
    @EnvironmentObject var settings: PartySettings
    
    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    HStack(spacing: 9) {
                        Text("JENGA").font(jFont(24, .bold)).foregroundColor(.white)
                        Text("PARTY")
                            .font(jFont(10, .bold)).tracking(2)
                            .foregroundColor(JColor.cyanDark)
                            .padding(.horizontal, 8).padding(.vertical, 3)
                            .background(Capsule().fill(JColor.cyan))
                    }
                    Spacer()
                    Text("👤")
                        .frame(width: 38, height: 38)
                        .overlay(Circle().stroke(Color(hex: "3a3a46"), lineWidth: 1.5))
                        .contentShape(Rectangle())
                        .onTapGesture { flow.show(.profile) }
                }

                bigCard(title: "Host a Party",
                        subtitle: "Build the tower, gather players",
                        color: JColor.pink, shadow: JColor.pinkShadow,
                        titleColor: .white, subColor: Color(hex: "ffd9ea"))
                    .padding(.top, 18)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        manager.createRoom()
                        flow.show(.hostLobby) }

                bigCard(title: "Join a Party",
                        subtitle: "Enter a 4-letter code",
                        color: JColor.cyan, shadow: JColor.cyanShadow,
                        titleColor: JColor.cyanDark, subColor: Color(hex: "0a4a5c"))
                    .padding(.top, 14)
                    .contentShape(Rectangle())
                    .onTapGesture { flow.show(.joinCode) }

                Spacer()

                HStack(spacing: 10) {
                    smallTile("⚙ Settings")
                        .onTapGesture { flow.show(.settings) }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 22)
        }
        .onAppear {
            dareService.fetchLibraryDares()
            profileService.fetchProfile()
            
            AudioManager.shared.startBackgroundMusic()
            
            
        }
    }

    private func bigCard(title: String, subtitle: String, color: Color, shadow: Color,
                         titleColor: Color, subColor: Color) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(jFont(20, .bold)).foregroundColor(titleColor)
                Text(subtitle).font(jFont(12.5, .medium)).foregroundColor(subColor)
            }
            Spacer()
            Text("›").font(jFont(26, .bold)).foregroundColor(titleColor)
        }
        .padding(.horizontal, 20).padding(.vertical, 17)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 20).fill(shadow).offset(y: 6)
                RoundedRectangle(cornerRadius: 20).fill(color)
            }
        )
    }

    private func smallTile(_ text: String) -> some View {
        Text(text)
            .font(jFont(14))
            .foregroundColor(Color(hex: "cfd0e0"))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 13)
            .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card))
    }
}

#Preview {
    HomeView()
        .environmentObject(PartyFlow())
        .environmentObject(GameManager())
        .environmentObject(DareService())
        .environmentObject(ProfileService())
        .environmentObject(PartySettings())
}
