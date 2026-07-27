//
//  Jenga: Party Edition
//  ProfileService.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import Foundation
import FirebaseFirestore
import FirebaseAuth

class ProfileService: ObservableObject {
    @Published var currentProfile: UserProfile?
    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?
    
    func fetchProfile() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        listener = db.collection("users").document(uid)
            .addSnapshotListener { [weak self] (snapshot, error) in
                if let error = error {
                    print("Error fetching profile: \(error)")
                    return
                }
                guard let data = try? snapshot?.data(as: UserProfile.self) else { return }
                self?.currentProfile = data
            }
    }
    
    func createProfileIfNeeded(name: String) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let ref = db.collection("users").document(uid)
        ref.getDocument { snapshot, error in
            if snapshot?.exists != true {
                let newProfile = UserProfile(id: uid, name: name)
                try? ref.setData(from: newProfile)
            }
        }
    }
    
    func recordGameResults(won: Bool) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let ref = db.collection("users").document(uid)
        ref.updateData([
            "gamesPlayed": FieldValue.increment(Int64(1)),
            "wins": FieldValue.increment(Int64(won ? 1 : 0))
        ])
    }
    
    func incTower(fell: Bool) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        if fell {
            let ref = db.collection("users").document(uid)
            ref.updateData(["towerFell": FieldValue.increment(Int64(1))])
        }
    }
    
    deinit {
        listener?.remove()
    }
    
}
