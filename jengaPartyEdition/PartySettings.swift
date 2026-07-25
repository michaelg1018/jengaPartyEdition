import SwiftUI

final class PartySettings: ObservableObject {
    @Published var musicOn: Bool {
        didSet { store.set(musicOn, forKey: "musicOn") }
    }
    @Published var soundOn: Bool {
        didSet { store.set(soundOn, forKey: "soundOn") }
    }
    @Published var hapticsOn: Bool {
        didSet { store.set(hapticsOn, forKey: "hapticsOn") }
    }
    @Published var volume: Double {
        didSet { store.set(volume, forKey: "volume") }
    }
    @Published var sensitivity: Double {
        didSet { store.set(sensitivity, forKey: "sensitivity") }
    }

    private let store = UserDefaults.standard

    init() {
        musicOn = store.object(forKey: "musicOn") as? Bool ?? true
        soundOn = store.object(forKey: "soundOn") as? Bool ?? true
        hapticsOn = store.object(forKey: "hapticsOn") as? Bool ?? true
        volume = store.object(forKey: "volume") as? Double ?? 0.7
        sensitivity = store.object(forKey: "sensitivity") as? Double ?? 0.8
    }
}
