import SwiftUI
import UserNotifications

class SettingsViewModel: ObservableObject {
    @AppStorage("appTheme") var selectedTheme: AppTheme = .system
    
    // Smart Alarm configuration
    @AppStorage("smartWakeWindow") var smartWakeWindow: Int = 30 // minutes before alarm to start sensing
    @AppStorage("hapticAlarm") var hapticAlarm: Bool = true // vibrate gently before ringing
    @AppStorage("hapticFeedbackEnabled") var hapticFeedbackEnabled: Bool = true // UI haptic feedback

    
    /// Guard flag to prevent re-entrant didSet → enableNotifications → didSet loop.
    private var isUpdatingNotifications = false
    
    @AppStorage("isNotificationsEnabled") var isNotificationsEnabled: Bool = false {
        didSet {
            guard !isUpdatingNotifications else { return }
            if isNotificationsEnabled {
                enableNotifications()
            }
        }
    }
    
    func checkNotificationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                self.isUpdatingNotifications = true
                self.isNotificationsEnabled = (settings.authorizationStatus == .authorized)
                self.isUpdatingNotifications = false
            }
        }
    }
    
    private func enableNotifications() {
        isUpdatingNotifications = true
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
            DispatchQueue.main.async {
                self.isNotificationsEnabled = success
                self.isUpdatingNotifications = false
            }
        }
    }
}
