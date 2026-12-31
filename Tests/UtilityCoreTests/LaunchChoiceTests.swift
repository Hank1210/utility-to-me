import XCTest
@testable import UtilityCore

final class LaunchChoiceTests: XCTestCase {
    private func copy(_ v: String, _ o: ToolCopy.Origin) -> ToolCopy {
        ToolCopy(url: URL(fileURLWithPath: "/\(o)/\(v).app"), version: v, origin: o)
    }

    func testNewerVersionWins() {
        let old = copy("1.9.0", .installed), new = copy("1.10.0", .bundled)
        XCTAssertEqual(LaunchChoice.pick(bundled: new, installed: [old], alwaysBundled: false), new)
        let newer = copy("2.0", .installed)
        XCTAssertEqual(LaunchChoice.pick(bundled: new, installed: [old, newer], alwaysBundled: false), newer)
    }

    func testSameVersionPrefersInstalled() {
        let i = copy("1.2.0", .installed)
        XCTAssertEqual(LaunchChoice.pick(bundled: copy("1.2", .bundled), installed: [i], alwaysBundled: false), i)
    }

    func testAlwaysBundledAndMissingCopies() {
        let b = copy("1.0", .bundled), i = copy("2.0", .installed)
        XCTAssertEqual(LaunchChoice.pick(bundled: b, installed: [i], alwaysBundled: true), b)
        XCTAssertEqual(LaunchChoice.pick(bundled: nil, installed: [i], alwaysBundled: true), i)
        XCTAssertEqual(LaunchChoice.pick(bundled: b, installed: [], alwaysBundled: false), b)
        XCTAssertNil(LaunchChoice.pick(bundled: nil, installed: [], alwaysBundled: false))
    }
}
