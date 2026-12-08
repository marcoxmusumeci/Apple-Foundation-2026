import Foundation

extension Array where Element == Double {
    var mean: Double {
        guard !isEmpty else { return 0 }
        return reduce(0, +) / Double(count)
    }

    var standardDeviation: Double {
        guard count > 1 else { return 0 }
        let m = mean
        let variance = reduce(0) { partialResult, value in
            partialResult + pow(value - m, 2)
        } / Double(count)
        return sqrt(variance)
    }
}
