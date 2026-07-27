//
//  Jenga: Party Edition
//  SettingsView.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var flow: PartyFlow
    @EnvironmentObject var settings: PartySettings

    var body: some View {
        ZStack {
            JColor.bgMenu.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 12) {
                    Text("‹").font(jFont(18)).foregroundColor(Color(hex: "8a8a99"))
                        .contentShape(Rectangle())
                        .onTapGesture { flow.back() }
                    Text("Settings").font(jFont(22, .bold)).foregroundColor(.white)
                }

                SectionLabel(text: "AUDIO").padding(.top, 20).padding(.bottom, 9)

                VStack(spacing: 0) {
                    toggleRow("Music", $settings.musicOn)
                        .onChange(of: settings.musicOn) {_, isOn in
                            if isOn {
                                AudioManager.shared.startBackgroundMusic()
                            } else {
                                AudioManager.shared.pauseBackgroundMusic()
                            }
                        }
                    divider
                    VStack(spacing: 9) {
                        HStack {
                            Text("Volume").font(jFont(13)).foregroundColor(Color(hex: "aaaaaa"))
                            Spacer()
                            Text("\(Int(settings.volume * 100))%").font(jFont(13)).foregroundColor(Color(hex: "aaaaaa"))
                        }
                        SliderTrack(fraction: $settings.volume, color: JColor.yellow)
                    }
                    .padding(14)
                }
                .background(RoundedRectangle(cornerRadius: 16).fill(JColor.card))

                SectionLabel(text: "GAMEPLAY").padding(.top, 20).padding(.bottom, 9)

                VStack(spacing: 0) {
                    toggleRow("Haptics", $settings.hapticsOn)
                    divider
                    VStack(spacing: 9) {
                        HStack {
                            Text("Level sensitivity").font(jFont(13)).foregroundColor(Color(hex: "aaaaaa"))
                            Spacer()
                            Text(sensitivityLabel).font(jFont(13)).foregroundColor(JColor.cyan)
                        }
                        SliderTrack(fraction: $settings.sensitivity, color: JColor.cyan)
                        HStack {
                            Text("Easy").font(jFont(10.5, .medium)).foregroundColor(JColor.textMuted)
                            Spacer()
                            Text("Strict").font(jFont(10.5, .medium)).foregroundColor(JColor.textMuted)
                        }
                    }
                    .padding(14)
                }
                .background(RoundedRectangle(cornerRadius: 16).fill(JColor.card))

                Spacer()

                HStack(spacing: 7) {
                    Text("☁").font(.system(size: 13))
                    Text("Settings sync to your account & restore on any device")
                        .font(jFont(11.5))
                }
                .foregroundColor(Color(hex: "6a7a86"))
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 22)
        }
    }

    private var sensitivityLabel: String {
        if settings.sensitivity > 0.66 { return "Strict" }
        if settings.sensitivity > 0.33 { return "Normal" }
        return "Easy"
    }

    private var divider: some View {
        Rectangle().fill(Color(hex: "26263a")).frame(height: 1).padding(.horizontal, 16)
    }

    private func toggleRow(_ title: String, _ isOn: Binding<Bool>) -> some View {
        HStack {
            Text(title).font(jFont(15)).foregroundColor(Color(hex: "eeeeee"))
            Spacer()
            TogglePill(on: isOn)
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
    }
}

#Preview {
    SettingsView()
        .environmentObject(PartyFlow())
        .environmentObject(PartySettings())
}
