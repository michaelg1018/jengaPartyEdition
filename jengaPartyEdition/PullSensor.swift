//
//  Jenga: Party Edition
//  PullSensor.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import Foundation
import CoreMotion

enum PullResult {
    case none
    case success
    case knockedOver
}

final class PullSensor: ObservableObject {
    @Published var tiltDegrees: Double = 0
    @Published var isLevel: Bool = true
    @Published var slideProgress: Double = 0
    @Published var result: PullResult = .none

    var levelThreshold: Double = 8

    private let motion = CMMotionManager()

    func start() {
        guard motion.isDeviceMotionAvailable else { return }
        slideProgress = 0
        result = .none
        motion.deviceMotionUpdateInterval = 1.0 / 60.0
        motion.startDeviceMotionUpdates(to: .main) { [weak self] data, _ in
            guard let self = self, let data = data else { return }
            guard self.result == .none else { return }
            let roll = data.attitude.roll
            let pitch = data.attitude.pitch
            let tilt = sqrt(roll * roll + pitch * pitch) * 180 / .pi
            self.tiltDegrees = tilt
            self.isLevel = tilt < self.levelThreshold
            if self.isLevel && data.userAcceleration.x > 0.05 {
                // bump this number up if it still needs too much movement
                self.slideProgress = min(self.slideProgress + data.userAcceleration.x * 0.3, 1)
            }
            if self.slideProgress >= 1 {
                self.result = .success
            } else if self.slideProgress > 0 && tilt > self.levelThreshold * 2 {
                self.result = .knockedOver
            }
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
    }
}
