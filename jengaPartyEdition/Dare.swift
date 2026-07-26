import Foundation
import FirebaseFirestore

struct Dare: Identifiable, Codable {
    @DocumentID var id: String?
    var dare: String
    var timer: Bool
    var emoji: String = "🎯"
    var subtext: String = "Default"
    
    // Emoji & subtext have no Firestore equivalent in base-dares (defaulted above)
    enum CodingKeys: String, CodingKey {
        case dare = "Dare"
        case timer = "Timed"
    }
}
