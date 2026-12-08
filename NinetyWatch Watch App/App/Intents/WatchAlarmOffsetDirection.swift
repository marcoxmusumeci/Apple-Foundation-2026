import AppIntents
import Foundation

enum WatchAlarmOffsetDirection: String, AppEnum {
    case forward
    case backward

    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Direzione"

    static let caseDisplayRepresentations: [WatchAlarmOffsetDirection: DisplayRepresentation] = [
        .forward: DisplayRepresentation(title: "in avanti", synonyms: ["avanti", "forward", "later"]),
        .backward: DisplayRepresentation(title: "indietro", synonyms: ["backward", "earlier"])
    ]
}
