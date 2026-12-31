import AppKit
import UtilityCore

func loc(_ de: String, _ en: String) -> String {
    Locale.preferredLanguages.first?.hasPrefix("de") == true ? de : en
}

/// Sucht die Kopien eines Werkzeugs und startet die passende.
@MainActor
enum Launcher {
    static func choice(for tool: Tool, alwaysBundled: Bool) -> ToolCopy? {
        let inside = Bundle.main.bundleURL.appending(path: "Contents/Helpers/\(tool.bundleFileName)")
        let bundled = version(at: inside).map { ToolCopy(url: inside, version: $0, origin: .bundled) }
        let installed = NSWorkspace.shared.urlsForApplications(withBundleIdentifier: tool.id)
            .filter(isInApplicationsFolder)
            .compactMap { url in version(at: url).map { ToolCopy(url: url, version: $0, origin: .installed) } }
        return LaunchChoice.pick(bundled: bundled, installed: installed, alwaysBundled: alwaysBundled)
    }

    /// Läuft das Werkzeug schon, kommt es nur nach vorn: Zwei Versionen sollen nie zugleich dieselben Einstellungen nutzen.
    static func open(_ tool: Tool, alwaysBundled: Bool) async throws {
        if let url = NSRunningApplication.runningApplications(withBundleIdentifier: tool.id).first?.bundleURL {
            _ = try await NSWorkspace.shared.openApplication(at: url, configuration: .init())
            return
        }
        guard let copy = choice(for: tool, alwaysBundled: alwaysBundled) else { throw CocoaError(.fileNoSuchFile) }
        _ = try await NSWorkspace.shared.openApplication(at: copy.url, configuration: .init())
    }

    /// Nur echte Installationen: keine Builds, Papierkorb-Kopien oder Kopien in einer anderen Sammel-App.
    private static func isInApplicationsFolder(_ url: URL) -> Bool {
        let parent = url.deletingLastPathComponent().path
        // In der Sandbox zeigt NSHomeDirectory() auf den Container, deshalb getpwuid.
        let home = getpwuid(getuid()).map { String(cString: $0.pointee.pw_dir) } ?? NSHomeDirectory()
        return parent == "/Applications" || parent == home + "/Applications"
    }

    private static func version(at url: URL) -> String? {
        // Direkt lesen: Bundle(url:) behält nach einem Update die alten Werte.
        guard let data = try? Data(contentsOf: url.appending(path: "Contents/Info.plist")),
              let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any]
        else { return nil }
        return plist["CFBundleShortVersionString"] as? String
    }
}
