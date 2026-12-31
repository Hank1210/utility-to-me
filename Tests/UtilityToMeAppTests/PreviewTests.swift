import UtilityCore
import SwiftUI
import XCTest
@testable import UtilityToMeApp

final class PreviewTests: XCTestCase {
    /// Zeichnet das Startfenster nach build.noindex/design-preview/, hell und dunkel.
    @MainActor func testRendersStartWindow() throws {
        let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        let folder = root.appending(path: "build.noindex/design-preview")
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let copies = Dictionary(uniqueKeysWithValues: Tool.all.map { tool in
            (tool.id, ToolCopy(url: root.appending(path: "build.noindex/Utility to me.app/Contents/Helpers/\(tool.bundleFileName)"), version: "1.0", origin: .bundled))
        })
        for scheme in [ColorScheme.light, .dark] {
            // Über ein echtes Fenster: ImageRenderer gibt Systemfarben und Symbole ausgegraut wieder.
            let host = NSHostingView(rootView: StartContent(copies: copies) { _ in })
            let window = NSWindow(contentRect: NSRect(origin: .zero, size: host.fittingSize), styleMask: [.titled], backing: .buffered, defer: false)
            window.isReleasedWhenClosed = false
            window.appearance = NSAppearance(named: scheme == .dark ? .darkAqua : .aqua)
            window.contentView = host
            host.layoutSubtreeIfNeeded()
            RunLoop.main.run(until: Date().addingTimeInterval(0.3))
            let rep = try XCTUnwrap(host.bitmapImageRepForCachingDisplay(in: host.bounds))
            host.cacheDisplay(in: host.bounds, to: rep)
            let png = try XCTUnwrap(rep.representation(using: .png, properties: [:]))
            try png.write(to: folder.appending(path: "start-\(scheme).png"))
        }
    }
}
