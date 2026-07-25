import Foundation
import FirebaseFirestore

struct Dare: Identifiable, Codable {
    @DocumentID var id: String?
    var dare: String
    var timer: Bool
    var emoji: String = "🎯"
    var subtext: String = ""
}
