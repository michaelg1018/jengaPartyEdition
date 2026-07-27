//
//  Jenga: Party Edition
//  Leaderboard.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct LeaderboardView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                BackHeader(title: "Leaderboard")

                SegBar(options: ["Top players", "Recent"], activeIndex: 0,
                       activeColor: JColor.yellow, activeText: Color(hex: "5a3a00"))
                    .padding(.top, 14)

                VStack(spacing: 8) {
                    if gameState.players.isEmpty {
                        rankRow("1", "🎩", "Maya", "18", JColor.yellow, you: false)
                        rankRow("2", "🐱", "Priya", "15", Color(hex: "c7c7d2"), you: false)
                        rankRow("3", "🚀", "Leo", "11", Color(hex: "d59b6a"), you: false)
                        rankRow("4", "🌮", "Sam", "12", Color(hex: "7a7a88"), you: true)
                    } else {
                        // show the players from the game we're in, ranked by score
                        ForEach(Array(gameState.standings.enumerated()), id: \.element) { index, name in
                            rankRow("\(index + 1)", String(name.prefix(1)), name, "\(gameState.scores[name] ?? 0)", index == 0 ? JColor.yellow : JColor.textSecondary, you: name == gameState.players.first)
                        }
                    }
                }
                .padding(.top, 13)

                SectionLabel(text: "RECENT GAMES").padding(.top, 16).padding(.bottom, 9)

                VStack(spacing: 8) {
                    recentRow("Party KZ7Q", "Won 🏆", JColor.green, Color(hex: "12301e"), "2d")
                    recentRow("Party PLZ9", "Lost", JColor.pinkLight, Color(hex: "301418"), "5d")
                    recentRow("Party MB3X", "Won 🏆", JColor.green, Color(hex: "12301e"), "1w")
                }

                Spacer()

                HStack(spacing: 7) {
                    Text("☁").font(.system(size: 12))
                    Text("Rankings stored in Firebase").font(jFont(11))
                }
                .foregroundColor(Color(hex: "6a7a86")).frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 18).padding(.top, 16).padding(.bottom, 20)
        }
    }

    private func rankRow(_ rank: String, _ icon: String, _ name: String, _ wins: String, _ rankColor: Color, you: Bool) -> some View {
        HStack(spacing: 10) {
            Text(rank).font(jFont(15, .bold)).foregroundColor(rankColor).frame(width: 22)
            Text(icon).frame(width: 32, height: 32).background(RoundedRectangle(cornerRadius: 9).fill(JColor.card2))
            HStack(spacing: 6) {
                Text(name).font(jFont(14)).foregroundColor(Color(hex: "eeeeee"))
                if you {
                    Text("YOU").font(jFont(10)).foregroundColor(JColor.cyanDark)
                        .padding(.horizontal, 7).padding(.vertical, 2).background(Capsule().fill(JColor.cyan))
                }
            }
            Spacer()
            Text(wins).font(jFont(15, .bold)).foregroundColor(JColor.yellow)
            Text("wins").font(jFont(10.5, .medium)).foregroundColor(Color(hex: "7a7a88"))
        }
        .padding(.horizontal, 12).padding(.vertical, 9)
        .background(RoundedRectangle(cornerRadius: 13).fill(you ? Color(hex: "17262b") : JColor.card))
        .overlay(RoundedRectangle(cornerRadius: 13).stroke(you ? JColor.cyan : Color.clear, lineWidth: 1.5))
    }

    private func recentRow(_ party: String, _ status: String, _ statusColor: Color, _ statusBg: Color, _ time: String) -> some View {
        HStack(spacing: 10) {
            Text(party).font(jFont(13.5)).foregroundColor(Color(hex: "cfcfd6"))
            Spacer()
            Text(status).font(jFont(11.5, .bold)).foregroundColor(statusColor)
                .padding(.horizontal, 10).padding(.vertical, 4).background(Capsule().fill(statusBg))
            Text(time).font(jFont(11, .medium)).foregroundColor(Color(hex: "7a7a88"))
        }
        .padding(.horizontal, 12).padding(.vertical, 10)
        .background(RoundedRectangle(cornerRadius: 13).fill(JColor.card))
    }
}

#Preview {
    LeaderboardView()
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
}
