import SwiftUI

// MARK: - Theme-aware accent color

extension Color {
    /// Returns `.orange` in light mode, `.blue` in dark mode — matching the settings theme preview.
    static func themeAccent(for colorScheme: ColorScheme) -> Color {
        colorScheme == .light ? .orange : .blue
    }

    /// Softer schedule-specific accent tones used in the alarm screen.
    static func scheduleAccent(for colorScheme: ColorScheme) -> Color {
        if colorScheme == .light {
            return Color(red: 0.96, green: 0.67, blue: 0.30)
        } else {
            return Color(red: 0.17, green: 0.36, blue: 0.68)
        }
    }
}
