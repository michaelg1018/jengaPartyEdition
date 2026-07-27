//
//  Jenga: Party Edition
//  PullView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct PullView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var settings: PartySettings
    @EnvironmentObject var gameState: GameState
    @EnvironmentObject var manager: GameManager
    @StateObject private var sensor = PullSensor()
    @EnvironmentObject var profileService: ProfileService

    @State private var secondsLeft: Int = 0
    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var timerOn: Bool {
        (manager.currentRoom?.turnTimerSeconds ?? 0) > 0
    }

    private var bubbleShift: Double {
        min(sensor.tiltDegrees * 2.5, 55)
    }

    var body: some View {
        ZStack {
            JColor.bg.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("Hold it level").font(jFont(22, .bold)).foregroundColor(.white)
                Text("Your phone is the block in row 6.\nKeep it flat, then move the whole phone right.")
                    .font(jFont(13)).foregroundColor(JColor.textSecondary)
                    .multilineTextAlignment(.center).padding(.top, 3)

                ZStack {
                    Circle().fill(Color(hex: "0e1019"))
                    Circle().stroke(Color(hex: "2e3a5a"), lineWidth: 2)
                    Rectangle().fill(Color.white.opacity(0.14)).frame(width: 1.5)
                    Rectangle().fill(Color.white.opacity(0.14)).frame(height: 1.5)
                    Circle().stroke(JColor.cyan, style: StrokeStyle(lineWidth: 2, dash: [4])).frame(width: 62, height: 62)
                    Circle().fill(sensor.isLevel ? JColor.green : JColor.pinkLight).frame(width: 50, height: 50)
                        .offset(x: bubbleShift, y: bubbleShift * 0.6)
                        .shadow(color: (sensor.isLevel ? JColor.green : JColor.pinkLight).opacity(0.55), radius: 8)
                }
                .frame(width: 200, height: 200)
                .padding(.top, 18)

                Text(sensor.isLevel
                     ? "Steady ✓ · tilt \(String(format: "%.1f", sensor.tiltDegrees))°"
                     : "Too tilted · \(String(format: "%.1f", sensor.tiltDegrees))°")
                    .font(jFont(16, .bold))
                    .foregroundColor(sensor.isLevel ? JColor.green : JColor.pinkLight)
                    .padding(.top, 14)

                if timerOn {
                    Text("⏱ \(secondsLeft)s")
                        .font(jFont(14, .bold))
                        .foregroundColor(secondsLeft <= 5 ? JColor.pinkLight : JColor.cyan)
                        .padding(.top, 6)
                }

                Spacer()

                VStack(spacing: 7) {
                    HStack {
                        Text("Move your whole phone right").font(jFont(12)).foregroundColor(JColor.textSecondary)
                        Spacer()
                        Text("\(Int(sensor.slideProgress * 100))% out").font(jFont(12)).foregroundColor(JColor.cyan)
                    }
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 14).fill(Color(hex: "0e1019"))
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color(hex: "2e3a5a"), lineWidth: 1))
                            HStack {
                                Spacer()
                                Text("›››").font(jFont(19, .bold)).foregroundColor(JColor.cyan).padding(.trailing, 12)
                            }
                            RoundedRectangle(cornerRadius: 9).fill(Color(hex: "eef6ff")).frame(width: 34, height: 50)
                                .offset(x: sensor.slideProgress * (geo.size.width - 34))
                        }
                    }
                    .frame(height: 62)
                    Text("Don't touch the screen — glide the device itself").font(jFont(11.5)).foregroundColor(JColor.textMuted)
                }
            }
            .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 22)
        }
        .onAppear {
            sensor.levelThreshold = 15 - settings.sensitivity * 10
            secondsLeft = manager.currentRoom?.turnTimerSeconds ?? 0
            sensor.start()
        }
        .onDisappear { sensor.stop() }
        .onReceive(ticker) { _ in
            guard timerOn, sensor.result == .none else { return }
            if secondsLeft > 1 {
                secondsLeft -= 1
            } else if secondsLeft == 1 {
                secondsLeft = 0
                sensor.stop()
                manager.advanceTurn()
                flow.show(.game)
            }
        }
        .onChange(of: sensor.result) { _, newValue in
            if newValue == .success {
                gameState.pulledBlock()
                if Bool.random() {
                    flow.show(.darePopup)
                } else {
                    manager.advanceTurn()
                    flow.show(.game)
                }
            } else if newValue == .knockedOver {
                // they knocked the tower so the round is over
                gameState.knockedTower()
                profileService.incTower(fell: true)
                manager.knockedTower()
                flow.show(.roundOver)
            }
        }
    }
}

#Preview {
    PullView()
        .environmentObject(PartyFlow())
        .environmentObject(PartySettings())
        .environmentObject(GameState())
        .environmentObject(ProfileService())
        .environmentObject(GameManager())
}
