// MARK: - AlarmPeriod

enum AlarmPeriod {
    case am, pm
    var title: String      { self == .am ? "AM" : "PM" }
    var hourOffset: Int    { self == .am ? 0 : 12 }
    mutating func toggle() { self = self == .am ? .pm : .am }
}
