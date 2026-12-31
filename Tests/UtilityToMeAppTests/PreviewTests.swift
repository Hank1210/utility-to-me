import SwiftUI
import UtilityCore
import XCTest
@testable import UtilityToMeApp

@MainActor
final class PreviewTests: XCTestCase {
    private let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()

    /// Zeichnet beide Fenster nach build.noindex/design-preview/, hell und dunkel, Deutsch und Englisch.
    func testRendersWindows() throws {
        let before = Localization.current
        defer { Localization.current = before }
        let copies = Dictionary(uniqueKeysWithValues: Tool.all.map { tool in
            (tool.id, ToolCopy(url: root.appending(path: "build.noindex/Utility to me.app/Contents/Helpers/\(tool.bundleFileName)"), version: "1.0", origin: .bundled))
        })
        let (defaults, name) = try makeDefaults()
        defer { defaults.removePersistentDomain(forName: name) }
        for language in AppLanguage.allCases {
            let settings = LanguageSettings(defaults: defaults)
            settings.choice = language
            for dark in [false, true] {
                let suffix = "\(language.rawValue)-\(dark ? "dark" : "light")"
                try render(StartContent(copies: copies) { _ in }, dark: dark, name: "start-\(suffix)")
                try render(SettingsView(language: settings), dark: dark, name: "settings-\(suffix)")
            }
        }
    }

    func testLanguageChoiceIsAppliedAndRemembered() throws {
        let before = Localization.current
        defer { Localization.current = before }
        let (defaults, name) = try makeDefaults()
        defer { defaults.removePersistentDomain(forName: name) }

        let settings = LanguageSettings(defaults: defaults)
        XCTAssertNil(settings.choice)
        settings.choice = .en
        XCTAssertEqual(loc("Deutsch", "English"), "English")
        settings.choice = .de
        XCTAssertEqual(loc("Deutsch", "English"), "Deutsch")
        XCTAssertEqual(LanguageSettings(defaults: defaults).choice, .de)
        settings.choice = nil
        XCTAssertNil(LanguageSettings(defaults: defaults).choice)
        XCTAssertEqual(AppLanguage.preferred(["fr-FR", "de-DE"]), .en)
        XCTAssertEqual(AppLanguage.preferred(["de-AT"]), .de)
    }

    private func makeDefaults() throws -> (UserDefaults, String) {
        let name = "UtilityToMeTests-\(UUID().uuidString)"
        return (try XCTUnwrap(UserDefaults(suiteName: name)), name)
    }

    /// Über ein echtes Fenster: ImageRenderer gibt Systemfarben und Symbole ausgegraut wieder.
    private func render(_ view: some View, dark: Bool, name: String) throws {
        let folder = root.appending(path: "build.noindex/design-preview")
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let host = NSHostingView(rootView: view)
        let window = NSWindow(contentRect: NSRect(origin: .zero, size: host.fittingSize), styleMask: [.titled], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        window.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
        window.contentView = host
        host.layoutSubtreeIfNeeded()
        RunLoop.main.run(until: Date().addingTimeInterval(0.3))
        let rep = try XCTUnwrap(host.bitmapImageRepForCachingDisplay(in: host.bounds))
        host.cacheDisplay(in: host.bounds, to: rep)
        try XCTUnwrap(rep.representation(using: .png, properties: [:])).write(to: folder.appending(path: name + ".png"))
    }
}
