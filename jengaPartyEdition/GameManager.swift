//
//  Jenga: Party Edition
//  GameManager.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import Foundation
import FirebaseDatabase
import FirebaseAuth

@MainActor
class GameManager: ObservableObject {
    // MARK: - Firebase References
    private var ref: DatabaseReference = Database.database().reference()
    private var roomRef: DatabaseReference?
    
    // MARK: - Published Properties
    @Published var localPlayer: Player? = nil
    @Published var currentRoomCode: String? = nil
    @Published var currentRoom: GameRoom? = nil
    @Published var errorMessage: String? = nil

    // true when it's this phone's turn to pull
    var isMyTurn: Bool {
        currentRoom?.currentTurn == localPlayer?.id
    }

    // the name of whoever's turn it is
    var currentTurnName: String {
        guard let room = currentRoom else { return "" }
        return room.players[room.currentTurn]?.name ?? ""
    }

    var gameOver: Bool {
        guard let room = currentRoom else { return false }
        if room.winCondition == "Elimination" {
            let stillIn = room.turnOrder.filter { !room.outPlayers.contains($0) }
            return stillIn.count <= 1
        }
        return room.scores.values.contains { $0 >= room.pointsToWin }
    }

    var championName: String {
        guard let room = currentRoom else { return "" }
        if room.winCondition == "Elimination" {
            let stillIn = room.turnOrder.filter { !room.outPlayers.contains($0) }
            return room.players[stillIn.first ?? ""]?.name ?? ""
        }
        let topId = room.scores.max { $0.value < $1.value }?.key ?? ""
        return room.players[topId]?.name ?? ""
    }

    init() {
        setupLocalPlayer()
        // loadMockDataForTesting() // Uncomment to test UI without Firebase
    }
    
    // MARK: - Local Player Initialization
    private func setupLocalPlayer() {
        let uniqueID = UUID().uuidString
        self.localPlayer = Player(
            id: uniqueID,
            name: "Player_\(String(uniqueID.prefix(4)))",
            isHost: false
        )
    }
    
    func updatePlayerName(newName: String) {
        self.localPlayer?.name = newName
    }
    
    // MARK: - Host Game (Create Room)
    func createRoom() {
        guard var player = localPlayer else { return }
        player.isHost = true
        if let dn = Auth.auth().currentUser?.displayName, !dn.isEmpty {
            player.name = dn
        }
        self.localPlayer = player
        
        let allowedChars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
        let roomCode = String((0..<4).map { _ in allowedChars.randomElement()! })
        
        let roomData: [String: Any] = [
            "hostId": player.id,
            "gameState": "lobby",
            "players": [
                player.id: player.toDictionary
            ]
        ]
        
        ref.child("rooms").child(roomCode).setValue(roomData) { [weak self] error, _ in
            Task { @MainActor in
                guard let self = self else { return }
                
                if let error = error {
                    self.errorMessage = error.localizedDescription
                } else {
                    self.currentRoomCode = roomCode
                    // if the app closes, take this player out of the room automatically
                    self.ref.child("rooms").child(roomCode).child("players").child(player.id).onDisconnectRemoveValue()
                    self.listenToRoom(code: roomCode)
                }
            }
        }
    }

    // Join Game
    func joinRoom(code: String) {
        guard var player = localPlayer else { return }
        if let dn = Auth.auth().currentUser?.displayName, !dn.isEmpty {
            player.name = dn
        }
        self.localPlayer = player
        let cleanCode = code.uppercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !cleanCode.isEmpty else {
            self.errorMessage = "Please enter a room code."
            return
        }
        
        let targetRoomRef = ref.child("rooms").child(cleanCode)
        
        targetRoomRef.observeSingleEvent(of: .value) { [weak self] snapshot in
            Task { @MainActor in
                guard let self = self else { return }
                
                guard snapshot.exists() else {
                    self.errorMessage = "Room \(cleanCode) not found."
                    return
                }
                
                targetRoomRef.child("players").child(player.id).setValue(player.toDictionary) { error, _ in
                    Task { @MainActor in
                        if let error = error {
                            self.errorMessage = error.localizedDescription
                        } else {
                            self.currentRoomCode = cleanCode
                            // auto-remove this player if their app disconnects
                            self.ref.child("rooms").child(cleanCode).child("players").child(player.id).onDisconnectRemoveValue()
                            self.listenToRoom(code: cleanCode)
                        }
                    }
                }
            }
        }
    }
    
    // Realtime Synchronization Listener
    private func listenToRoom(code: String) {
        roomRef?.removeAllObservers()
        roomRef = ref.child("rooms").child(code)
        
        roomRef?.observe(.value) { [weak self] snapshot in
            Task { @MainActor in
                guard let self = self else { return }
                
                guard snapshot.exists(), let data = snapshot.value as? [String: Any] else {
                    self.leaveRoom()
                    return
                }
                
                let hostId = data["hostId"] as? String ?? ""
                let gameState = data["gameState"] as? String ?? "lobby"
                
                var loadedPlayers: [String: Player] = [:]
                if let playersRaw = data["players"] as? [String: [String: Any]] {
                    for (playerId, playerDict) in playersRaw {
                        let name = playerDict["name"] as? String ?? "Unknown"
                        let isHost = playerDict["isHost"] as? Bool ?? false
                        
                        loadedPlayers[playerId] = Player(
                            id: playerId,
                            name: name,
                            isHost: isHost
                        )
                    }
                }
                
                // pull the turn and score info out of the room
                let turnOrder = data["turnOrder"] as? [String] ?? []
                let currentTurn = data["currentTurn"] as? String ?? ""
                let round = data["round"] as? Int ?? 1
                let pointsToWin = data["pointsToWin"] as? Int ?? 5
                let outPlayers = data["outPlayers"] as? [String] ?? []
                let winCondition = data["winCondition"] as? String ?? "Survivor"
                let turnTimerSeconds = data["turnTimerSeconds"] as? Int ?? 0

                var loadedScores: [String: Int] = [:]
                if let scoresRaw = data["scores"] as? [String: Any] {
                    for (pid, val) in scoresRaw {
                        loadedScores[pid] = val as? Int ?? 0
                    }
                }

                self.currentRoom = GameRoom(
                    hostId: hostId,
                    gameState: gameState,
                    players: loadedPlayers,
                    turnOrder: turnOrder,
                    currentTurn: currentTurn,
                    scores: loadedScores,
                    round: round,
                    pointsToWin: pointsToWin,
                    outPlayers: outPlayers,
                    winCondition: winCondition,
                    turnTimerSeconds: turnTimerSeconds
                )
            }
        }
    }
    
    // Transition Game State
    func startGame(settings:GameSettings) {
        guard let code = currentRoomCode, localPlayer?.isHost == true else { return }

        // set the turn order from the players, sorted so every phone agrees
        let ids = (currentRoom?.players.keys.sorted()) ?? []
        var startScores: [String: Int] = [:]
        for id in ids {
            startScores[id] = 0
        }

        ref.child("rooms").child(code).updateChildValues([
                "gameState": "playing",
                "settings": settings.toDictionary,
                "turnOrder": ids,
                "currentTurn": ids.first ?? "",
                "scores": startScores,
                "round": 1,
                "pointsToWin": settings.pointsToWin,
                "outPlayers": [String](),
                "winCondition": settings.winCondition,
                "turnTimerSeconds": settings.turnTimerSeconds
            ])
    }

    // move the turn to the next player that isn't out
    func advanceTurn() {
        guard let code = currentRoomCode, let room = currentRoom else { return }
        let order = room.turnOrder
        guard !order.isEmpty else { return }

        var index = order.firstIndex(of: room.currentTurn) ?? 0
        // step forward until we find someone still in, but dont loop forever
        var tries = 0
        repeat {
            index = (index + 1) % order.count
            tries += 1
        } while room.outPlayers.contains(order[index]) && tries < order.count
        ref.child("rooms").child(code).child("currentTurn").setValue(order[index])
    }

    // mark the current player as out for the rest of this round
    func markOut() {
        guard let code = currentRoomCode, let room = currentRoom else { return }
        var outs = room.outPlayers
        if !outs.contains(room.currentTurn) {
            outs.append(room.currentTurn)
        }
        ref.child("rooms").child(code).child("outPlayers").setValue(outs)
    }

    func knockedTower() {
        guard let code = currentRoomCode, let room = currentRoom else { return }
        let order = room.turnOrder
        guard !order.isEmpty else { return }

        let index = order.firstIndex(of: room.currentTurn) ?? 0

        if room.winCondition == "Elimination" {
            var outs = room.outPlayers
            if !outs.contains(room.currentTurn) {
                outs.append(room.currentTurn)
            }
            var nextIndex = index
            var tries = 0
            repeat {
                nextIndex = (nextIndex + 1) % order.count
                tries += 1
            } while outs.contains(order[nextIndex]) && tries < order.count

            ref.child("rooms").child(code).updateChildValues([
                "outPlayers": outs,
                "currentTurn": order[nextIndex],
                "round": room.round + 1
            ])
        } else {
            let prevIndex = (index - 1 + order.count) % order.count
            let winner = order[prevIndex]

            var newScores = room.scores
            newScores[winner] = (newScores[winner] ?? 0) + 1

            ref.child("rooms").child(code).updateChildValues([
                "scores": newScores,
                "round": room.round + 1,
                "currentTurn": order.first ?? "",
                "outPlayers": [String]()
            ])
        }
    }

    // Leave & Cleanup Logic
    func leaveRoom() {
        roomRef?.removeAllObservers()
        roomRef = nil
        
        // just take ourselves out, don't nuke the whole room or everyone else gets kicked
        if let code = currentRoomCode, let playerId = localPlayer?.id {
            ref.child("rooms").child(code).child("players").child(playerId).removeValue()
        }

        self.currentRoomCode = nil
        self.currentRoom = nil
        self.localPlayer?.isHost = false
    }
    
    // Testing 
    func loadMockDataForTesting() {
        let hostPlayer = Player(id: "host_123", name: "Maya (You)", isHost: true)
        self.localPlayer = hostPlayer
        self.currentRoomCode = "TEST"
        
        let guest1 = Player(id: "guest_abc", name: "Leo", isHost: false)
        let guest2 = Player(id: "guest_def", name: "Priya", isHost: false)
        let guest3 = Player(id: "guest_ghi", name: "Sam", isHost: false)
        
        let mockPlayers: [String: Player] = [
            hostPlayer.id: hostPlayer,
            guest1.id: guest1,
            guest2.id: guest2,
            guest3.id: guest3
        ]
        
        self.currentRoom = GameRoom(
            hostId: hostPlayer.id,
            gameState: "lobby",
            players: mockPlayers
        )
    }
}
