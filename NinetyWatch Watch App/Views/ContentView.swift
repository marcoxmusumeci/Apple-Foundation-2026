import SwiftUI

// MARK: - Root View

struct ContentView: View {
    @StateObject var sensorManager = WatchSensorManager.shared
    @StateObject var hapticManager = HapticWakeUpManager.shared
    @State private var isEditingTime   = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                WatchSingleAlarmView(
                    sensorManager: sensorManager,
                    isEditingTime: $isEditingTime
                )

                if !isEditingTime {
                    VStack {
                        Spacer()
                        WatchStatusFooter(sensorManager: sensorManager)
                            .padding(.bottom, 2)
                    }
                    .ignoresSafeArea(.all, edges: .bottom)
                }

                if hapticManager.isPlaying {
                    AlarmView()
                        .environmentObject(sensorManager)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .zIndex(10)
                }
            }
            .containerBackground(.black.gradient, for: .navigation)

            .onAppear {
                sensorManager.refreshStoredAlarmStateIfNeeded()
                sensorManager.requestHealthPermissions { _ in }
            }
        }
    }
}
