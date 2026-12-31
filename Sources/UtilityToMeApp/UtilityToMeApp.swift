import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
}

@main
struct UtilityToMeApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate
    @State private var language = LanguageSettings()

    var body: some Scene {
        Window("Utility to me", id: "main") { StartView().id(language.choice) }
            .windowResizability(.contentSize)
        Settings { SettingsView(language: language).id(language.choice) }
    }
}

struct SettingsView: View {
    @Bindable var language: LanguageSettings
    @AppStorage("alwaysBundled") private var alwaysBundled = false

    var body: some View {
        Form {
            Section {
                Picker(loc("Sprache der App:", "App language:"), selection: $language.choice) {
                    Text(loc("Wie System (Standard)", "Same as system (default)")).tag(AppLanguage?.none)
                    ForEach(AppLanguage.allCases, id: \.self) { Text(verbatim: $0.displayName).tag(Optional($0)) }
                }
                Text(loc("Fenster wechseln sofort, die Menüleiste nach einem Neustart der App. Jedes Werkzeug hat seine eigene Spracheinstellung.",
                         "Windows change right away, the menu bar after you restart the app. Each tool has its own language setting."))
                    .font(.callout).foregroundStyle(.secondary)
            }
            Section {
                Toggle(loc("Immer die enthaltenen Werkzeuge starten", "Always open the included tools"), isOn: $alwaysBundled)
                Text(loc("Aus: Die neuere Version startet, bei gleicher Version die einzeln installierte.",
                         "Off: The newer version opens. If both are the same, the separately installed one opens."))
                    .font(.callout).foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
        .frame(width: 480, height: 225)
    }
}
