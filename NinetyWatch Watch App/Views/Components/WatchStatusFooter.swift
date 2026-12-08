import SwiftUI

// MARK: - Status Footer

struct WatchStatusFooter: View {
    @ObservedObject var sensorManager: WatchSensorManager

    private var isWatchOnly: Bool {
        sensorManager.connectionStatus.contains("Watch only") ||
        sensorManager.connectionStatus.contains("Phone sync disabled")
    }
    private var isSynced: Bool {
        sensorManager.connectionStatus.contains("reachable") ||
        sensorManager.connectionStatus.contains("enabled") ||
        isWatchOnly
    }
    private var statusText: String {
        if isWatchOnly { return WatchCopy.current.text(.watchOnly) }
        if isSynced    { return WatchCopy.current.text(.synced) }
        if sensorManager.connectionStatus.contains("unavailable") {
            return WatchCopy.current.text(.phoneUnavailable)
        }
        return WatchCopy.current.text(.syncing)
    }

    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(isSynced ? Color.green : Color.red)
                .frame(width: 5, height: 5)
            Text(statusText)
                .font(.system(size: 10, weight: .medium, design: .rounded))
                .foregroundStyle(.secondary.opacity(0.8))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 4)
        .background(Capsule().fill(.white.opacity(0.05)))
    }
}
