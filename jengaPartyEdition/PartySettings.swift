//
//  Jenga: Party Edition
//  PartySettings.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI
import FirebaseFirestore
import FirebaseAuth

struct SyncedPartySetting: Codable {
    var musicOn: Bool
    var hapticsOn: Bool
    var volume: Double
    var sensitivity: Double
}

final class PartySettings: ObservableObject {
    @Published var musicOn: Bool {
        didSet {
            if musicOn {
                AudioManager.shared.startBackgroundMusic()
            }
            else {
                AudioManager.shared.pauseBackgroundMusic()
            }
            save()
        }
    }
    @Published var hapticsOn: Bool {
        didSet { save() }
    }
    @Published var volume: Double {
        didSet {
            AudioManager.shared.setVolume(Float(volume))
            save()
        }
    }
    @Published var sensitivity: Double {
        didSet { save() }
    }

    private let store = UserDefaults.standard
    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?
    private var isApplyingRemoteUpdate = false  // Prevents rewriting while applying value from Firestore
    
    init() {
        // Load from local cache for UI before signing in
        musicOn = store.object(forKey: "musicOn") as? Bool ?? true
        hapticsOn = store.object(forKey: "hapticsOn") as? Bool ?? true
        volume = store.object(forKey: "volume") as? Double ?? 0.7
        sensitivity = store.object(forKey: "sensitivity") as? Double ?? 0.8
    }
    
    func startSyncing() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        listener?.remove()
        
        let ref = db.collection("users").document(uid).collection("settings").document("prefs")
        listener = ref.addSnapshotListener { [weak self] snapshot, error in
            guard let self else { return }
            if let error = error {
                print("⚠️ Error syncing settings: \(error.localizedDescription)")
                return
            }
            guard let snapshot, snapshot.exists,
                  let remote = try? snapshot.data(as: SyncedPartySetting.self) else {
                  // Nothing saved in settings yet
                self.pushToFirestore(uid: uid)
                return
            }
            
            self.isApplyingRemoteUpdate = true
            self.musicOn = remote.musicOn
            self.hapticsOn = remote.hapticsOn
            self.volume = remote.volume
            self.sensitivity = remote.sensitivity
            self.isApplyingRemoteUpdate = false
            
            self.cacheLocally()
        }
    }
    
    // Stop listening (on sign-out)
    func stopSyncing() {
        listener?.remove()
        listener = nil
    }
    
    private func save() {
        cacheLocally()
        
        guard !isApplyingRemoteUpdate, let uid = Auth.auth().currentUser?.uid else { return }
        pushToFirestore(uid: uid)
    }
    
    private func cacheLocally() {
        store.set(musicOn, forKey: "musicOn")
        store.set(hapticsOn, forKey: "hapticsOn")
        store.set(volume, forKey: "volume")
        store.set(sensitivity, forKey: "sensitivity")
    }
    
    private func pushToFirestore(uid: String) {
        let data = SyncedPartySetting(musicOn: musicOn, hapticsOn: hapticsOn, volume: volume, sensitivity: sensitivity)
        do {
            try db.collection("users").document(uid).collection("settings").document("prefs")
                .setData(from: data, merge: true)
        } catch {
            print("⚠️ Error saving settings to Firestore: \(error.localizedDescription)")
        }
    }
    
    deinit {
        listener?.remove()
    }
}
