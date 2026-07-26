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
                print("Default dares decoded:", self.defaultDaresCache.map { ($0.id ?? "NIL", $0.dare) }) // debug print
                self.poolDares = self.defaultDaresCache + self.userDaresCache
            }
        
        // User's custom dares
        guard let uid = Auth.auth().currentUser?.uid else { return }
        userListener = db.collection("users").document(uid).collection("dares")
            .addSnapshotListener { [weak self] snapshot, error in
                if let error = error {
                    print("Error fetching custom dares: \(error)")
                    return
                }
                guard let self = self, let docs = snapshot?.documents else { return }
                self.userDaresCache = docs.compactMap { try? $0.data(as: Dare.self) }
                print("User dares decoded:", self.userDaresCache.map { ($0.id ?? "NIL", $0.dare) }) // debug print
                self.libraryDares = self.defaultDaresCache + self.userDaresCache  // all
            }
    }
    
    func addDare(_ text: String, hasTimer: Bool, emoji: String = "✍️", subtext: String = "Custom") {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        print("addDare: uid is \(uid)")
        let newDare = Dare(dare: text, timer: hasTimer, emoji: emoji, subtext: subtext)
//        libraryDares.append(newDare)
        do {
            _ = try db.collection("users").document(uid).collection("dares").addDocument(from: newDare)
        } catch {
            print("Error adding dare: \(error)")
        }
    }
    
    func deleteDare(_ dare: Dare) {
        guard let uid = Auth.auth().currentUser?.uid, let id = dare.id else { return }
        db.collection("users").document(uid).collection("dares").document(id).delete { error in
//        libraryDares.removeAll { $0.id == dare.id }
//        poolDares.removeAll { $0.id == dare.id }
//        
//        db.collection("dares").document(id).delete { error in
            if let error = error {
                print("Error deleting dare: \(error)")
            }
        }
    }
    
    // MARK: Pool = per-party
    
    // Gets user's dares to be shown for that specific game once started
    func fetchPoolDares(partyCode: String) {
        db.collection("parties").document(partyCode).collection("activeDares")
            .addSnapshotListener { [weak self] snapshot, error in
                if let error = error {
                    print("Error fetching pool dares: \(error)")
                    return
                }
                guard let self = self, let docs = snapshot?.documents else { return }
                self.poolDares = docs.compactMap { try? $0.data(as: Dare.self) }
            }
    }
    
    // Gets random dare when block pulled
    func randomPoolDare() -> Dare? {
        poolDares.randomElement()
    }
 
    deinit {
        defaultListener?.remove()
        userListener?.remove()
    }
    
    
}
