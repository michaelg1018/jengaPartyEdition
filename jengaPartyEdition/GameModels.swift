//
//  Jenga: Party Edition
//  GameModels.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import Foundation

// Game Settings chosen by the host
struct GameSettings {
    // pre chosen options 
    var winCondition: String = "Survivor"
    var pointsToWin: Int = 5
    var turnTimerSeconds: Int = 30
    
    var toDictionary: [String: Any] {
        [
            "winCondition": winCondition,
            "pointsToWin": pointsToWin,
            "turnTimerSeconds": turnTimerSeconds
        ]
    }
}

// Player Model
struct Player: Identifiable {
    var id: String      // Unique ID (UUID string) to identify the player
    var name: String    // Display name
    var isHost: Bool    // Set to true if this player created the room
    
    // Convert this struct into a simple Firebase-friendly dictionary format
    var toDictionary: [String: Any] {
        return [
            "id": id,
            "name": name,
            "isHost": isHost
        ]
    }
}

// Game Room Model
struct GameRoom {
    var hostId: String             // The ID of the player who holds host privileges
    var gameState: String          // Controls screen flow (e.g., "lobby", "playing", "ended")
    var players: [String: Player]  // Dictionary tracking all players in the room keyed by their ID
    var turnOrder: [String] = []   // player ids in the order they take turns
    var currentTurn: String = ""   // id of the player whose turn it is right now
    var scores: [String: Int] = [:] // points for each player id
    var round: Int = 1             // what round the game is on
    var pointsToWin: Int = 5       // points needed to win the game
    var outPlayers: [String] = []  // ids of players that passed and are out this round
    var winCondition: String = "Survivor"
    var turnTimerSeconds: Int = 0
    var lastKnockedBy: String = ""
    var lastRoundWinner: String = ""
    var turnStartedAt: Double = 0  // server time (ms) the current turn began
    var lastEndReason: String = "knock"  // "knock" or "timeout"
    var readyPlayers: [String] = []  // ids of players who tapped ready for the next round
}
