import Foundation
import FirebaseFirestore
import FirebaseAuth

class DareService: ObservableObject {
    @Published var libraryDares: [Dare] = [] // default dares + user customs merged
    @Published var poolDares: [Dare] = []
    
    private let db = Firestore.firestore()
    private var defaultListener: ListenerRegistration?
    private var userListener: ListenerRegistration?
    private var defaultDaresCache: [Dare] = []
    private var userDaresCache: [Dare] = []
    
    func fetchLibraryDares() {
        // Shared defaults
        defaultListener = db.collection("base-dares")
            .addSnapshotListener { [weak self] snapshot, error in
                if let error = error {
                    print("Error fetching default dares: \(error)")
                    return
                }
                guard let self = self, let docs = snapshot?.documents else { return }
                self.defaultDaresCache = docs.compactMap { try? $0.data(as: Dare.self) }
                self.poolDares = self.defaultDaresCache + self.userDaresCache
            }
        
        // User's custom dares
        guard let uid = Auth.auth().currentUser?.uid else { return }
        userListener = db.collection("dares")
            .addSnapshotListener { [weak self] snapshot, error in
                guard let self = self, let docs = snapshot?.documents else { return }
                self.userDaresCache = docs.compactMap { try? $0.data(as: Dare.self) }
                self.libraryDares = self.userDaresCache        // custom only
                self.poolDares = self.defaultDaresCache + self.userDaresCache  // all
            }
    }
    
    func addDare(_ text: String, hasTimer: Bool, emoji: String = "✍️", subtext: String = "Custom") {
        let newDare = Dare(dare: text, timer: hasTimer, emoji: emoji, subtext: subtext)
        libraryDares.append(newDare)
        do {
            _ = try db.collection("dares").addDocument(from: newDare)
        } catch {
            print("Error adding dare: \(error)")
        }
    }
    
    func deleteDare(_ dare: Dare) {
        guard let id = dare.id else { return }
        libraryDares.removeAll { $0.id == dare.id }
        poolDares.removeAll { $0.id == dare.id }
        
        db.collection("dares").document(id).delete { error in
            if let error = error {
                print("Error deleting dare: \(error)")
            }
        }
    }
 
    deinit {
        defaultListener?.remove()
        userListener?.remove()
    }
    
    
}
