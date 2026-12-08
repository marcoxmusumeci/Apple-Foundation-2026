import Foundation

enum WatchWeeklyAlarmSyncState: Equatable {
    case synced
    case saving
    case saved
    case pending
    case unreachable
    case failed
}
