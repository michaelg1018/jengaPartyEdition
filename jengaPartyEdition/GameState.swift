//
//  Jenga: Party Edition
//  GameState.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

class GameState: ObservableObject {

    @Published var players: [String] = []
    @Published var round = 1
    @Published var turnIndex = 0
    @Published var scores: [String: Int] = [:]
    @Published var outPlayers: [String] = []
    @Published var blocksPulled = 0
    @Published var pointsToWin = 5
    @Published var currentDare = Dare(dare: "Do 10 jumping jacks!", timer: true, emoji: "🏃", subtext: "Active")
    @Published var lastRoundWinner = ""
    @Published var lastKnockedBy = ""
    
    //a few dares to use if the database ones aren't loaded
    let defaultDares: [Dare] = [
        Dare(dare: "Do 10 jumping jacks!", timer: true, emoji: "🏃", subtext: "Active"),
        Dare(dare: "Sing the chorus of any song", timer: false, emoji: "🎤", subtext: "Musical"),
        Dare(dare: "Talk in an accent until your next turn", timer: false, emoji: "🎭", subtext: "Silly"),
        Dare(dare: "Let the group pick your selfie pose", timer: false, emoji: "📸", subtext: "Social")
    ]

    //whose turn it is right now
    var currentPlayer: String {
        if players.isEmpty {
            return ""
        }
        return players[turnIndex]
    }

    //start a fresh game with these players
    func startGame(players: [String], pointsToWin: Int) {
        self.players = players
        self.pointsToWin = pointsToWin
        round = 1
        turnIndex = 0
        blocksPulled = 0
        outPlayers = []
        scores = [:]
        for p in players {
            scores[p] = 0
        }
    }

    //ran when a block gets pulled, picks a dare for this turn
    func pulledBlock() {
        blocksPulled += 1
        currentDare = defaultDares.randomElement() ?? defaultDares[0]
    }

    //player did their dare so move on to the next person
    func finishedDare() {
        nextTurn()
    }

    //player passed so they are out for this round
    func passedDare() {
        if !outPlayers.contains(currentPlayer) {
            outPlayers.append(currentPlayer)
        }
        nextTurn()
    }

    //the tower fell. the person right before gets the point
    func knockedTower() {
        lastKnockedBy = currentPlayer
        let winner = previousPlayer()
        lastRoundWinner = winner
        scores[winner, default: 0] += 1
    }

    //set things up for the next round
    func nextRound() {
        round += 1
        turnIndex = 0
        blocksPulled = 0
        outPlayers = []
    }

    //true when someone hit the points needed to win
    var gameOver: Bool {
        for p in players {
            if (scores[p] ?? 0) >= pointsToWin {
                return true
            }
        }
        return false
    }

    //the player with the most points
    var champion: String {
        var best = ""
        var bestScore = -1
        for p in players {
            let s = scores[p] ?? 0
            if s > bestScore {
                bestScore = s
                best = p
            }
        }
        return best
    }

    //players sorted by score, highest first
    var standings: [String] {
        return players.sorted { (scores[$0] ?? 0) > (scores[$1] ?? 0) }
    }

    //move to the next player that is still in the round
    private func nextTurn() {
        if players.isEmpty {
            return
        }
        turnIndex = (turnIndex + 1) % players.count
        var loops = 0
        while outPlayers.contains(players[turnIndex]) && loops < players.count {
            turnIndex = (turnIndex + 1) % players.count
            loops += 1
        }
    }

    //the player who went right before the current one
    private func previousPlayer() -> String {
        if players.isEmpty {
            return ""
        }
        let prev = (turnIndex - 1 + players.count) % players.count
        return players[prev]
    }
}
