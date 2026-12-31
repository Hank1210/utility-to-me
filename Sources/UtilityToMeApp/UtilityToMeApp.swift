import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
}

@main
struct UtilityToMeApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate

    var body: some Scene {
        Window("Utility to me", id: "main") { StartView() }
            .windowResizability(.contentSize)
        Settings { SettingsView() }
    }
}

struct SettingsView: View {
    @AppStorage("alwaysBundled") private var alwaysBundled = false

    var body: some View {
        Form {
            Toggle(loc("Immer die enthaltenen Werkzeuge starten", "Always open the included tools"), isOn: $alwaysBundled)
            Text(loc("Aus: Die neuere Version startet, bei gleicher Version die einzeln installierte.",
                     "Off: The newer version opens. If both are the same, the separately installed one opens."))
                .font(.caption).foregroundStyle(.secondary)
        }
        .formStyle(.grouped)
        .frame(width: 440, height: 130)
    }
}
