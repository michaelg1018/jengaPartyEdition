//
//  Jenga: Party Edition
//  ProfileView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI
import FirebaseAuth
import FirebaseCore
import FirebaseFirestore

struct ProfileView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var manager: GameManager
    @EnvironmentObject var dareService: DareService
    @EnvironmentObject var profileService: ProfileService
    
    var stats: [(String, String, Color)] {
        let wins = profileService.currentProfile?.wins ?? 0
        let played = profileService.currentProfile?.gamesPlayed ?? 0
        let winRate = played > 0 ? Int((Double(wins) / Double(played)) * 100) : 0
        let towers = profileService.currentProfile?.towerFell ?? 0
        return [
            ("\(wins)", "Games won", JColor.cyan),
            ("\(winRate)", "Win rate", JColor.green),
            ("\(played)", "Games Played", JColor.yellow),
            ("\(towers)", "Towers toppled", JColor.pinkLight)
        ]
    }
    
    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    BackHeader(title: "Profile")
                    Text("Sign out").font(jFont(13)).foregroundColor(JColor.pinkLight)
                        .onTapGesture {
                            // signs out
                            do {
                                try Auth.auth().signOut()
                                profileService.currentProfile = nil
                                flow.show(.login)
                            } catch {
                                print("Sign out failed: \(error.localizedDescription)")
                            }
                        }
                }

                HStack(spacing: 14) {
                    let username = profileService.currentProfile?.name
                    let creationDate = profileService.currentProfile?.createdAt
                    Text(String((username ?? "P").prefix(1))).font(jFont(26, .bold)).foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(RoundedRectangle(cornerRadius: 18).fill(JColor.purple))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(username ?? "Player").font(jFont(20, .bold)).foregroundColor(.white)
                        let joinDate = creationDate?.formatted(.dateTime.month(.abbreviated).year())
                        Text("@\(username ?? "P") · joined \(joinDate ?? "today")").font(jFont(12.5)).foregroundColor(JColor.textSecondary)
                    }
                }
                .padding(.top, 18)

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                    ForEach(stats, id: \.1) { s in
                        VStack(alignment: .leading, spacing: 1) {
                            Text(s.0).font(jFont(24, .bold)).foregroundColor(s.2)
                            Text(s.1).font(jFont(11.5)).foregroundColor(JColor.textSecondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(13)
                        .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card))
                    }
                }
                .padding(.top, 18)
                .contentShape(Rectangle())

                SectionLabel(text: "MY DARES").padding(.top, 18).padding(.bottom, 9)

                HStack(spacing: 11) {
                    Text("✍️").frame(width: 38, height: 38)
                        .background(RoundedRectangle(cornerRadius: 11).fill(JColor.card2))
                    VStack(alignment: .leading, spacing: 2) {
                        let dareCount = dareService.libraryDares.filter { $0.subtext == "Custom" }.count
                        Text("\(dareCount) custom dares").font(jFont(14.5)).foregroundColor(Color(hex: "eeeeee"))
                        Text("Reused in every party you host").font(jFont(11, .medium)).foregroundColor(Color(hex: "7a7a88"))
                    }
                    Spacer()
                    Text("›").font(jFont(18, .bold)).foregroundColor(JColor.textSecondary)
                }
                .padding(13)
                .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card))
                .onTapGesture { flow.show(.dareCustom)}

                Spacer()

                HStack(spacing: 7) {
                    Text("☁").font(.system(size: 12))
                    Text("Stats & dares synced via Firebase").font(jFont(11))
                }
                .foregroundColor(Color(hex: "6a7a86")).frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 18).padding(.top, 16).padding(.bottom, 20)
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(PartyFlow())
        .environmentObject(GameManager())
        .environmentObject(DareService())
        .environmentObject(ProfileService())
}
