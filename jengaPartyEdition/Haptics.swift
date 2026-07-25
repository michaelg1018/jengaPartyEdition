import UIKit

enum Haptics {
    static func tap() {
        let on = UserDefaults.standard.object(forKey: "hapticsOn") as? Bool ?? true
        if on {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
    }
}
