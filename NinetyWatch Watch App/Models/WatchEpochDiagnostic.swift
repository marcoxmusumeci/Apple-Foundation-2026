import Foundation

/// A 30-second epoch already aggregated and classified on Apple Watch.
struct WatchEpochDiagnostic: Codable, Sendable {
    let id: UUID
    let timestamp: Date
    let processedAt: Date
    let heartRateMean: Double
    let heartRateStd: Double
    let heartRateRange: Double
    let motionMagMean: Double
    let motionMagMax: Double
    let motionJerk: Double
    let rawStage: Int?
    let smoothedStage: Int?
    let stageTitle: String
}
