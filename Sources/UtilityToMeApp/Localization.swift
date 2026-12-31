import Foundation

/// Sprachen der Oberfläche.
enum AppLanguage: String, CaseIterable, Sendable {
    case de, en

    /// Name in der eigenen Sprache, für die Auswahl.
    var displayName: String { self == .de ? "Deutsch" : "English" }

    /// Deutsch, wenn es in den bevorzugten Sprachen vorn steht, sonst Englisch.
    static func preferred(_ languages: [String]) -> AppLanguage {
        (languages.first ?? "").lowercased().hasPrefix("de") ? .de : .en
    }
}

/// Die aktuelle Sprache. Die Texte stehen im Code als Paar (Deutsch, Englisch); `loc` wählt beim Anzeigen.
enum Localization {
    private static let lock = NSLock()
    nonisolated(unsafe) private static var value = AppLanguage.preferred(Locale.preferredLanguages)

    static var current: AppLanguage {
        get { lock.withLock { value } }
        set { lock.withLock { value = newValue } }
    }
}

/// Text in der gewählten Sprache. Gleiche Schreibweise wie `loc` in DocKit; hier eigen, damit die App ohne das Paket
/// auskommt. Ergebnisse nicht in `static let` ablegen, sonst folgen sie einem Wechsel der Sprache nicht.
func loc(_ de: String, _ en: String) -> String {
    Localization.current == .de ? de : en
}

/// Gemerkte Sprachwahl; ohne Wahl gilt die Sprache des Systems.
struct LanguageStore {
    private static let key = "language"
    /// Danach richtet sich macOS beim nächsten Start: Menüs und Dialoge, die nicht aus der App stammen.
    private static let systemKey = "AppleLanguages"
    let defaults: UserDefaults

    var choice: AppLanguage? { defaults.string(forKey: Self.key).flatMap(AppLanguage.init(rawValue:)) }

    func choose(_ language: AppLanguage?) {
        if let language {
            defaults.set(language.rawValue, forKey: Self.key)
            defaults.set([language.rawValue], forKey: Self.systemKey)
        } else {
            defaults.removeObject(forKey: Self.key)
            defaults.removeObject(forKey: Self.systemKey)
        }
        apply()
    }

    func apply() {
        Localization.current = choice ?? .preferred(defaults.stringArray(forKey: Self.systemKey) ?? Locale.preferredLanguages)
    }
}

/// Sprachwahl für die Oberfläche. Views bauen sich über `.id(language.choice)` nach einem Wechsel neu auf.
@MainActor @Observable
final class LanguageSettings {
    @ObservationIgnored private let store: LanguageStore
    var choice: AppLanguage? { didSet { store.choose(choice) } }

    init(defaults: UserDefaults = .standard) {
        store = LanguageStore(defaults: defaults)
        choice = store.choice
        store.apply()
    }
}
