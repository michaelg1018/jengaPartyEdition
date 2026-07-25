import Foundation
import FirebaseFirestore

class DareService: ObservableObject {
    @Published var dares: [Dare] = []
    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?
    
    func fetchDares() {
        listener = db.collection("dares").addSnapshotListener { [weak self] snapshot, error in
            if let error = error {
                print("Error fetching dares: \(error)")
                return
            }
            guard let docs = snapshot?.documents else { return }
            self?.dares = docs.compactMap { try? $0.data(as: Dare.self) }
        }
    }
    
    func addDare(_ text: String, hasTimer: Bool, emoji: String = "✍️", subtext: String = "Custom") {
        let newDare = Dare(dare: text, timer: hasTimer, emoji: emoji, subtext: subtext)
        do {
            _ = try db.collection("dares").addDocument(from: newDare)
        } catch {
            print("Error adding dare: \(error)")
        }
    }
    
    func deleteDare(_ dare: Dare) {
        guard let id = dare.id else { return }
        db.collection("dares").document(id).delete { error in
            if let error = error {
                print("Error deleting dare: \(error)")
            }
        }
    }
    
    func randomDare() -> Dare? {
        dares.randomElement()
    }
    
    deinit {
        listener?.remove()
    }
    
}
