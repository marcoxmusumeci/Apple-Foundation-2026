import AppIntents
import Foundation

enum AlarmOffsetDirection: String, AppEnum {
    case forward
    case backward

    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Direzione"

    static let caseDisplayRepresentations: [AlarmOffsetDirection: DisplayRepresentation] = [
        .forward: DisplayRepresentation(title: "in avanti", synonyms: ["avanti", "forward", "later"]),
        .backward: DisplayRepresentation(title: "indietro", synonyms: ["backward", "earlier"])
    ]

    var movesForward: Bool { self == .forward }
}
