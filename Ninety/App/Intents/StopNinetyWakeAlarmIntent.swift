import AppIntents
import Foundation

struct StopNinetyWakeAlarmIntent: LiveActivityIntent {
    static let title: LocalizedStringResource = "Ferma Sveglia Ninety"
    static let description = IntentDescription("Ferma la sveglia Ninety attiva.")
    static let openAppWhenRun = false

    @MainActor
    func perform() async throws -> some IntentResult {
        await SmartAlarmManager.shared.cancelSessionNow()
        return .result()
    }
}
