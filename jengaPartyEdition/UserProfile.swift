import Foundation
import FirebaseFirestore

struct UserProfile: Identifiable, Codable {
    @DocumentID var id: String?
    var name: String
    var wins: Int = 0
    var gamesPlayed: Int = 0
    var createdAt: Date = Date()
    var towerFell: Int = 0
}
