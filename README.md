# Team 4: Jenga: Party Edition

Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu

## About

Jenga: Party Edition is a multiplayer party game for iOS built with SwiftUI. Players join the same party with a 4-letter code and take turns pulling a block using their phone's motion sensors. Instead of a physical tower, your phone is the block: you hold it level and slide it out. Pull it clean and you might draw a dare, knock the tower over and the round ends. Players and scores stay synced across everyone's phones through Firebase.

## Dependencies

- Xcode 26 (built on 26.6)
- Swift 5 language version (Xcode 26 / Swift 6.3 toolchain)
- iOS 17.0 or newer (deployment target)
- Firebase, added through Swift Package Manager (resolves automatically on open): FirebaseAuth, FirebaseCore, FirebaseFirestore, FirebaseDatabase (Realtime Database)
- Apple frameworks used: SwiftUI, CoreMotion (the block pull), AVFoundation (background music), Gesture Recognition (drag and tap gesture), Multithreading (multiplayer/networking)

## Special Instructions (for testing)

- Open jengaPartyEdition.xcodeproj in Xcode and let Swift Package Manager finish resolving the Firebase packages, then press Run.
- The included GoogleService-Info.plist already connects to our live Firebase backend, so there is no Firebase account or setup needed on your end. Just make an account in the app and play.
- To make an account, use any email and a password of at least 6 characters. No email verification is required.
- The block pull uses the motion sensors, so the pulling part only works on a real iPhone. Everything else (accounts, lobbies, dares, the screens) works in the Simulator too.
- To try real multiplayer, run it on two devices, or one device and one simulator, and join the same party code. If you only have one, you can still host, look around, and start a game.
- To run on a real device, set your team under Signing and Capabilities first.

## How to Play

1. Make an account or log in.
2. One player hosts a party and shares the 4-letter code.
3. The others join with that code.
4. The host picks the rules (win condition, points to win, turn timer) and starts the game.
5. On your turn, hold the phone level and slide it to pull a block. Sometimes you draw a dare, do it or pass (passing takes you out for the round).
6. Knock the tower over and the round ends. First to the points (Survivor) or the last one standing (Elimination) wins.

## Features and Contributions

| Feature | Who worked on it (%) |
| :--- | :--- |
| Multiplayer and real-time networking (party codes, live sync) | Jaylen 60%, Joaquin 40% |
| Gameplay and round logic | Joaquin 60%, Zoe 40% |
| Game modes (Survivor and Elimination) and scoring | Zoe 60%, Joaquin 40% |
| Motion block pull and per-turn timer | Joaquin 60%, Jaylen 40% |
| UI, screens and navigation design | Michael 55%, Joaquin 45% |
| Login and accounts (Firebase Auth) | Michael 70%, Zoe 30% |
| Dares (creation, default library, Firestore storage) | Zoe 70%, Michael 30% |
| Profile and stats tracking | Michael 60%, Jaylen 40% |
| Settings (sound, haptics, sensitivity) | Zoe 65%, Michael 35% |
| Background music | Jaylen 70%, Michael 30% |
| Haptics | Jaylen 60%, Joaquin 40% |

# Additional Comment

We misunderstood the expectation regarding the presentation, thinking it should be brief and concise. This result in our presentation being barebone and lacking in details. We have amended our presentation slides to include what we would've demonstrated.