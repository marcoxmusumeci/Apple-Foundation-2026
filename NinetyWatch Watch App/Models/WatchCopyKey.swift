import Foundation

enum WatchCopyKey {
    case alarm
    case appName
    case nextAlarm
    case tapToChange
    case noActiveAlarms
    case setOnIPhone
    case today
    case tomorrow
    case monitoring
    case scheduled
    case waiting
    case attention
    case openWatchToSet
    case synced
    case queued
    case watchOnly
    case setAlarm
    case save
    case saved
    case syncPending
    case phoneUnavailable
    case syncFailed
    case syncing
    case wakeUp
    case deleteAlarm

    var englishKey: String {
        switch self {
        case .alarm: return "Alarm"
        case .appName: return "Ninety"
        case .nextAlarm: return "Next alarm"
        case .tapToChange: return "Tap to change"
        case .noActiveAlarms: return "No active alarms"
        case .setOnIPhone: return "Set your next alarm on iPhone"
        case .today: return "Today"
        case .tomorrow: return "Tomorrow"
        case .monitoring: return "Monitoring active"
        case .scheduled: return "Alarm scheduled"
        case .waiting: return "Waiting for the next alarm"
        case .attention: return "Attention"
        case .openWatchToSet: return "Open the Watch app to set it"
        case .synced: return "Synced"
        case .queued: return "Connected"
        case .watchOnly: return "Watch only"
        case .setAlarm: return "Set Ninety Alarm"
        case .save: return "Save"
        case .saved: return "Saved"
        case .syncPending: return "Pending sync"
        case .phoneUnavailable: return "iPhone unavailable"
        case .syncFailed: return "Sync failed"
        case .syncing: return "Syncing"
        case .wakeUp: return "Wake Up!"
        case .deleteAlarm: return "Delete Alarm"
        }
    }
}
