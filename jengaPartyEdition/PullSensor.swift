import Foundation
import CoreMotion

final class PullSensor: ObservableObject {
    @Published var tiltDegrees: Double = 0
    @Published var isLevel: Bool = true
    @Published var slideProgress: Double = 0

    var levelThreshold: Double = 8

    private let motion = CMMotionManager()

    func start() {
        guard motion.isDeviceMotionAvailable else { return }
        slideProgress = 0
        motion.deviceMotionUpdateInterval = 1.0 / 60.0
        motion.startDeviceMotionUpdates(to: .main) { [weak self] data, _ in
            guard let self = self, let data = data else { return }
            let roll = data.attitude.roll
            let pitch = data.attitude.pitch
            let tilt = sqrt(roll * roll + pitch * pitch) * 180 / .pi
            self.tiltDegrees = tilt
            self.isLevel = tilt < self.levelThreshold
            if self.isLevel && data.userAcceleration.x > 0.05 {
                self.slideProgress = min(self.slideProgress + data.userAcceleration.x * 0.05, 1)
            }
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
    }
}
