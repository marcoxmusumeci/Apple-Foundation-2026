import SwiftUI

// MARK: - Smart Window Card
// Avoid repeatForever animations: they keep the watchOS render loop at high CPU usage.

struct SmartWindowCard: View {
    var alarmDate: Date?

    private var startDate: Date {
        (alarmDate ?? Date()).addingTimeInterval(-1800)
    }

    private func fmt(_ d: Date?) -> String {
        guard let d else { return "--:--" }
        let lang = UserDefaults.standard.string(forKey: "appLanguage") ?? "en"
        return d.formatted(Date.FormatStyle().locale(Locale(identifier: lang)).hour().minute())
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            // Header
            HStack(spacing: 6) {
                Image(systemName: "moon.zzz.fill")
                    .foregroundStyle(.green)
                    .font(.system(size: 13))
                Text("Smart Wake Window")
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white)
            }

            // Gradient bar (static — no animation to avoid CPU spin)
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.white.opacity(0.08))
                    .frame(height: 8)

                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [Color.green.opacity(0.4), Color.green],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 8)

                // Deadline dot at trailing edge with a subtle bell icon
                HStack {
                    Spacer()
                    Circle()
                        .fill(Color.green)
                        .frame(width: 16, height: 16)
                        .overlay(
                            Image(systemName: "bell.fill")
                                .font(.system(size: 8))
                                .foregroundStyle(.black)
                        )
                        .overlay(Circle().strokeBorder(.black.opacity(0.6), lineWidth: 1.5))
                        .shadow(color: .green.opacity(0.5), radius: 3)
                }
            }

            // Time labels
            HStack {
                VStack(alignment: .leading, spacing: 1) {
                    Text(fmt(startDate))
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.8))
                    Text("Monitoring starts".localized(for: UserDefaults.standard.string(forKey: "appLanguage") ?? "en"))
                        .font(.system(size: 10, design: .rounded))
                        .foregroundStyle(.secondary)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 1) {
                    Text(fmt(alarmDate))
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(.green)
                    Text("Hard deadline".localized(for: UserDefaults.standard.string(forKey: "appLanguage") ?? "en"))
                        .font(.system(size: 10, design: .rounded))
                        .foregroundStyle(.green.opacity(0.7))
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.green.opacity(0.10))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.green.opacity(0.25), lineWidth: 1)
                )
        )
    }
}
