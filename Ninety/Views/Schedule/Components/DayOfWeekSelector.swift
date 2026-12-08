import SwiftUI

struct DayOfWeekSelector: View {
    let scheduledWeekdays: Set<Int>
    let selectedWeekday: Int
    let onSelect: (Int) -> Void
    
    @AppStorage("appLanguage") var appLanguage: String = AppLanguage.english.rawValue
    @Environment(\.colorScheme) var colorScheme
    
    var accent: Color { .scheduleAccent(for: colorScheme) }

    struct WeekdayInfo: Identifiable {
        let id: Int // 1-indexed weekday (1=Sun, 2=Mon...)
        let symbol: String
    }

    var orderedWeekdays: [WeekdayInfo] {
        var calendar = Calendar.current
        calendar.locale = Locale(identifier: appLanguage)
        let symbols = calendar.veryShortWeekdaySymbols
        let firstWeekday = calendar.firstWeekday // Usually 1 (Sun) or 2 (Mon)
        
        return (0..<7).map { i in
            let index = (firstWeekday - 1 + i) % 7
            return WeekdayInfo(id: index + 1, symbol: symbols[index])
        }
    }
    
    var body: some View {
        HStack(spacing: 10) {
            ForEach(orderedWeekdays) { day in
                let isScheduled = scheduledWeekdays.contains(day.id)
                let isSelected = selectedWeekday == day.id

                Button {
                    onSelect(day.id)
                } label: {
                    Text(day.symbol)
                        .font(.footnote.weight(.semibold))
                        .frame(width: 34, height: 34)
                        .foregroundStyle(isScheduled ? Color.white : Color.primary.opacity(0.9))
                        .background {
                            Circle()
                                .fill(isScheduled ? accent.opacity(0.25) : Color.white.opacity(0.08))
                                .overlay(
                                    Circle()
                                        .strokeBorder(isSelected ? Color.primary.opacity(0.4) : Color.clear, lineWidth: 1.5)
                                )
                                .glassEffect(.regular.tint(isScheduled ? accent : .clear), in: Circle())
                                .scaleEffect(isSelected ? 1.1 : 1.0)
                                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isSelected)
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .glassEffect(.regular, in: Capsule())
    }
}

/// Note: This is an iOS-specific implementation of the custom wheel picker.
/// It intentionally diverges from `WatchCustomWheelPicker` in the Watch target.
/// Divergences include:
/// - iOS uses `UISelectionFeedbackGenerator` for haptics, whereas WatchOS uses `WKInterfaceDevice`.
/// - Item sizes, font weights, and spacing are optimized for larger iOS screens vs small Watch displays.
/// - Blur and opacity transformations are adapted for the iOS design language.
/// A shared component was avoided to prevent leaking UIKit dependencies to WatchOS and to allow 
/// fine-grained platform-specific layout tuning.
