# Team 4: Jenga: Party Edition

Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu

## About

Jenga: Party Edition is a multiplayer party game for iOS built with SwiftUI. Players join the same party with a 4-letter code and take turns pulling a block using their phone's motion sensors. Instead of a physical tower, your phone is the block: you hold it level and slide it out. Pull it clean and you might draw a dare, knock the tower over and the round ends. Players and scores stay synced across everyone's phones through Firebase.

## Features

- Real-time multiplayer: host or join a party by code, everyone stays in sync
- Motion based pulling: level detection and a slide gesture using CoreMotion
- Dares: a shared default library plus custom dares you make, saved to your account
- Two win conditions: Survivor (first to the set points) and Elimination (last player standing)
- Per turn timer with a live countdown that auto passes your turn if you run out of time
- Accounts and stats: sign in and your wins, games played and towers toppled are tracked
- Background music and haptics, both can be turned off in Settings
- Adjustable settings: sound, volume, haptics, and level sensitivity for the pull

## Requirements

- Xcode 26 (built on 26.6)
- iOS 17.0 or newer (deployment target)
- Swift 5 language version
- Firebase, added through Swift Package Manager: FirebaseAuth, FirebaseCore, FirebaseFirestore, FirebaseDatabase (Realtime Database)
- Apple frameworks: SwiftUI, CoreMotion (the pull), AVFoundation (music)

## Firebase Setup

The app uses a Firebase project for accounts, dares, and the live game rooms.

- GoogleService-Info.plist is already included in the repo.
- The Firebase Swift packages resolve automatically when you open the project in Xcode.
- On the Firebase side, Authentication (Email/Password), Cloud Firestore, and Realtime Database need to be enabled.

## Build and Run

1. Open jengaPartyEdition.xcodeproj in Xcode.
2. Let Swift Package Manager finish resolving the Firebase packages.
3. Pick a simulator or your iPhone at the top and press Run.
4. To run on a real device, set your team under Signing and Capabilities first.

Note: the block pull uses the motion sensors, so the pulling part only works on a real iPhone. Everything else (accounts, lobbies, dares, screens) works in the simulator too. For real multiplayer, run it on two devices, or a device and a simulator, in the same party.

## How to Play

1. Make an account or log in.
2. One player hosts a party and shares the 4-letter code.
3. The others join with that code.
4. The host picks the rules (win condition, points to win, turn timer) and starts the game.
5. On your turn, hold the phone level and slide it to pull a block. Sometimes you draw a dare, do it or pass (passing takes you out for the round).
6. Knock the tower over and the round ends. First to the points (Survivor) or the last one standing (Elimination) wins.

## Who Did What

| Feature | Contribution |
| :--- | :--- |
| Multiplayer and real-time networking | Joaquin 60%, Jaylen 40% |
| Gameplay and round logic | Joaquin 60%, Zoe 40% |
| Game modes (Survivor / Elimination) and scoring | Joaquin 70%, Zoe 30% |
| Motion pull mechanic and turn timer | Joaquin 75%, Jaylen 25% |
| UI, screens and design | Joaquin 70%, Michael 30% |
| Login and accounts (Firebase Auth) | Michael 80%, Zoe 20% |
| Dares (creation, default library, Firestore) | Michael 60%, Zoe 40% |
| Profile and stats tracking | Michael 70%, Jaylen 30% |
| Settings | Zoe 60%, Michael 40% |
| Background music | Jaylen 80%, Joaquin 20% |
| Haptics | Joaquin 60%, Jaylen 40% |
