import AudioToolbox
import UIKit

enum SoundPlayer {
    static let soundEnabledKey = "winequiz.soundEnabled"
    static let hapticsEnabledKey = "winequiz.hapticsEnabled"

    private static var isSoundEnabled: Bool {
        UserDefaults.standard.object(forKey: soundEnabledKey) as? Bool ?? true
    }

    private static var isHapticsEnabled: Bool {
        UserDefaults.standard.object(forKey: hapticsEnabledKey) as? Bool ?? true
    }

    static func playSelect() {
        impact(.light)
    }

    static func playCorrect() {
        play(1057)
        notify(.success)
    }

    static func playIncorrect() {
        play(1053)
        notify(.error)
    }

    static func playFinish() {
        play(1025)
        notify(.success)
    }

    private static func play(_ soundID: SystemSoundID) {
        guard isSoundEnabled else {
            return
        }

        AudioServicesPlaySystemSound(soundID)
    }

    private static func notify(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        guard isHapticsEnabled else {
            return
        }

        UINotificationFeedbackGenerator().notificationOccurred(type)
    }

    private static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        guard isHapticsEnabled else {
            return
        }

        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
}
