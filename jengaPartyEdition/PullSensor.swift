import Foundation
import CoreMotion

final class PullSensor: ObservableObject {
    @Published var tiltDegrees: Double = 0
    @Published var isLevel: Bool = true

    var levelThreshold: Double = 8

    private let motion = CMMotionManager()

    func start() {
        guard motion.isDeviceMotionAvailable else { return }
        motion.deviceMotionUpdateInterval = 1.0 / 60.0
        motion.startDeviceMotionUpdates(to: .main) { [weak self] data, _ in
            guard let self = self, let data = data else { return }
            let roll = data.attitude.roll
            let pitch = data.attitude.pitch
            let tilt = sqrt(roll * roll + pitch * pitch) * 180 / .pi
            self.tiltDegrees = tilt
            self.isLevel = tilt < self.levelThreshold
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
    }
}
