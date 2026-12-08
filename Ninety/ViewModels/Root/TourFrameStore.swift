import SwiftUI

// MARK: - Shared Frame Store

class TourFrameStore: ObservableObject {
    @Published var clockPillFrame: CGRect   = .zero
    @Published var daySelectorFrame: CGRect = .zero
    @Published var alarmButtonFrame: CGRect = .zero
}
