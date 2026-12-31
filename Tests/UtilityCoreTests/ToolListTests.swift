import XCTest
@testable import UtilityCore

final class ToolListTests: XCTestCase {
    /// Startfenster und Build müssen dieselben Werkzeuge kennen, sonst fehlt eine Kachel oder eine App.
    func testListMatchesBuildManifest() throws {
        let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        let rows = try String(contentsOf: root.appending(path: "Support/tools.txt"), encoding: .utf8)
            .split(separator: "\n").filter { !$0.hasPrefix("#") }
            .map { $0.split(separator: "|").map(String.init) }
        XCTAssertEqual(Set(rows.map { "\($0[4])|\($0[5])" }), Set(Tool.all.map { "\($0.bundleFileName)|\($0.id)" }))
        XCTAssertEqual(rows.count, Tool.all.count)
    }
}
