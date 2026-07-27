//
//  Jenga: Party Edition
//  UserProfile.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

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
