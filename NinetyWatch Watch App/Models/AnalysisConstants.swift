import Foundation

enum AnalysisConstants {
    /// The maximum allowed time gap (in seconds) between sensor payloads before the ML analysis buffer is reset.
    static let maxSensorGapThreshold: TimeInterval = 300
}
