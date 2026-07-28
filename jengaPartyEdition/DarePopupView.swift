//
//  Jenga: Party Edition
//  DarePopupView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct DarePopupView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var gameState: GameState
    @EnvironmentObject var manager: GameManager
    let dare: Dare
    
    @State private var secondsLeft: Int = 15
    @State private var timerHandle: Timer?

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()
            Color.black.opacity(0.72).ignoresSafeArea()

            VStack(spacing: 0) {
                Text("— DARE! —").font(jFont(13, .bold)).tracking(4).foregroundColor(JColor.yellow)
                
                Text(dare.timer ? "⏱ Timed" : "🎯 No Timer").font(jFont(12)).foregroundColor(Color(hex: "1f9d57"))
                    .padding(.horizontal, 12).padding(.vertical, 5)
                    .background(Capsule().fill(Color(hex: "e6fbef")))
                    .padding(.top, 14)
                
                Text(dare.dare).font(jFont(30, .bold)).foregroundColor(.white)
                    .multilineTextAlignment(.center).padding(.top, 16)
                
                if dare.timer {
                    ZStack {
                        Circle().stroke(JColor.card2, lineWidth: 5)
                        Circle().trim(from: 0, to: CGFloat(secondsLeft) / 15.0).stroke(JColor.yellow, lineWidth: 5).rotationEffect(.degrees(-90))
                        //                        Text("15").font(jFont(24, .bold)).foregroundColor(.white)
                        Text("\(secondsLeft)").font(jFont(24, .bold)).foregroundColor(.white)
                    }
                    .frame(width: 84, height: 84).padding(.top, 20)
                    
                    Text("seconds left").font(jFont(11)).foregroundColor(Color(hex: "7a7a88")).padding(.top, 8)
                }
                //                ZStack {
                //                    Circle().stroke(JColor.card2, lineWidth: 5)
                //                    Circle().trim(from: 0, to: 0.5).stroke(JColor.yellow, lineWidth: 5).rotationEffect(.degrees(-90))
                //                    Text("15").font(jFont(24, .bold)).foregroundColor(.white)
                //                }
                //                .frame(width: 84, height: 84).padding(.top, 20)
                //
                //                Text("seconds left").font(jFont(11)).foregroundColor(Color(hex: "7a7a88")).padding(.top, 8)
                
                ChunkyButton(title: "Did it! ✓", color: JColor.green, shadow: JColor.greenShadow, textColor: Color(hex: "06301a"), action: {
                    timerHandle?.invalidate()
                    // they did the dare so it's the next players turn
                    gameState.finishedDare()
                    manager.advanceTurn()
                    flow.goTo(.game)
                })
                    .padding(.top, 20)

                Text("I pass 😬 — I'm out").font(jFont(14)).foregroundColor(JColor.pinkLight)
                    .padding(.top, 10)
                    .padding(.vertical, 8).padding(.horizontal, 24)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        timerHandle?.invalidate()
                        // they passed so they are out, move on
                        gameState.passedDare()
                        manager.markOut()
                        manager.advanceTurn()
                        flow.goTo(.game)
                    }
            }
            .padding(24)
            .background(RoundedRectangle(cornerRadius: 24).fill(Color(hex: "1c1c27"))
                .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color(hex: "2a2a38"), lineWidth: 1)))
            .padding(.horizontal, 22)
        }
        .onAppear {
            guard dare.timer else { return }
            timerHandle = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { t in
                if secondsLeft > 0 {
                    secondsLeft -= 1
                } else {
                    t.invalidate()
                    // time ran out, just count it as done and keep going
                    gameState.finishedDare()
                    manager.advanceTurn()
                    flow.goTo(.game)
                }
            }
        }
        .onDisappear {
            timerHandle?.invalidate()
        }
    }
}

#Preview {
    DarePopupView(dare: Dare(dare: "Do 10 jumping jacks!", timer: true, emoji: "🏃", subtext: "Active"))
        .environmentObject(PartyFlow())
        .environmentObject(GameState())
        .environmentObject(GameManager())
}
