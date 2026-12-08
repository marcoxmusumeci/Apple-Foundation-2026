import Foundation

struct WatchCopy {
    let localeIdentifier: String

    var normalizedIdentifier: String {
        localeIdentifier.replacingOccurrences(of: "_", with: "-").lowercased()
    }

    var languageCode: String {
        if normalizedIdentifier.hasPrefix("zh-hans") { return "zh-Hans" }
        if normalizedIdentifier.hasPrefix("ar") { return "ar" }
        if normalizedIdentifier.hasPrefix("it") { return "it" }
        if normalizedIdentifier.hasPrefix("es") { return "es" }
        return "en"
    }

    func text(_ key: WatchCopyKey) -> String {
        return key.englishKey.localized(for: localeIdentifier)
    }

    static var deviceLanguage: String {
        guard let preferred = Locale.preferredLanguages.first else { return "en" }
        let prefix = String(preferred.prefix(2)).lowercased()
        if ["en", "it", "es", "zh", "ar"].contains(prefix) {
            return prefix
        }
        return "en"
    }

    static var current: WatchCopy {
        let saved = UserDefaults.standard.string(forKey: "appLanguage") ?? "en"
        return WatchCopy(localeIdentifier: saved)
    }
}
