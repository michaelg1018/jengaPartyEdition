//
//  AudioManager.swift
//  jengaPartyEdition
//
//  Created by Mosley, Jaylen A on 7/26/26.
//

import Foundation
import AVFoundation

class AudioManager: ObservableObject {
    static let shared = AudioManager()
   
    private var musicPlayer: AVAudioPlayer?

    // 🎵 Call this to start playing music continuously
    func startBackgroundMusic() {
        guard musicPlayer == nil else {
            musicPlayer?.play()
            return
        }

        // Locate music file in bundle
        guard let url = Bundle.main.url(forResource: "backgroundMusic", withExtension: "mp3") else {
            print("⚠️ Background music file not found in bundle.")
            return
        }

        do {
            // Configure audio session to play in background/mix correctly
            try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)

            musicPlayer = try AVAudioPlayer(contentsOf: url)
            musicPlayer?.numberOfLoops = -1 // -1 means loop forever
            musicPlayer?.volume = 0.8
            musicPlayer?.prepareToPlay()
            musicPlayer?.play()
        } catch {
            print("⚠️ Error loading background music: \(error.localizedDescription)")
        }
    }

    // ⏸ Pause or stop music
    func pauseBackgroundMusic() {
        musicPlayer?.pause()
    }
   
    // 🔊 Set music volume (0.0 to 1.0)
    func setVolume(_ volume: Float) {
        musicPlayer?.volume = volume
    }
}
