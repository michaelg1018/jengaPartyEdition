//
//  Jenga: Party Edition
//  Dare.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import Foundation
import FirebaseFirestore

struct Dare: Identifiable, Codable {
    @DocumentID var id: String?
    var dare: String
    var timer: Bool
    var emoji: String
    var subtext: String
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self._id = try container.decode(DocumentID<String>.self, forKey: .id)
        dare = try container.decode(String.self, forKey: .dare)
        timer = try container.decode(Bool.self, forKey: .timer)
        emoji = try container.decodeIfPresent(String.self, forKey: .emoji) ?? "🎯"
        subtext = try container.decodeIfPresent(String.self, forKey: .subtext) ?? "Default"
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case dare = "Dare"
        case timer = "Timed"
        case emoji
        case subtext
    }
    
    init(dare: String, timer: Bool, emoji: String = "🎯", subtext: String = "Default") {
        self.dare = dare
        self.timer = timer
        self.emoji = emoji
        self.subtext = subtext
    }
}
