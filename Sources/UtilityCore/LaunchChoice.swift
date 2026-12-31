import Foundation

/// Eine gefundene Kopie eines Werkzeugs.
public struct ToolCopy: Equatable, Sendable {
    public enum Origin: Sendable { case bundled, installed }
    public let url: URL
    public let version: String
    public let origin: Origin

    public init(url: URL, version: String, origin: Origin) {
        self.url = url
        self.version = version
        self.origin = origin
    }
}

public enum LaunchChoice {
    /// Die neuere Version gewinnt; bei gleicher Version die einzeln installierte.
    /// `alwaysBundled` startet immer die enthaltene Kopie, sofern es sie gibt.
    public static func pick(bundled: ToolCopy?, installed: [ToolCopy], alwaysBundled: Bool) -> ToolCopy? {
        if alwaysBundled, let bundled { return bundled }
        let newest = installed.max { isOlder($0.version, $1.version) }
        guard let bundled else { return newest }
        guard let newest else { return bundled }
        return isOlder(newest.version, bundled.version) ? bundled : newest
    }

    /// Vergleicht Zahl für Zahl, damit 1.10 neuer ist als 1.9 und 1.2 gleich 1.2.0.
    public static func isOlder(_ a: String, _ b: String) -> Bool {
        let x = a.split(separator: ".").map { Int($0) ?? 0 }
        let y = b.split(separator: ".").map { Int($0) ?? 0 }
        for i in 0..<max(x.count, y.count) {
            let l = i < x.count ? x[i] : 0, r = i < y.count ? y[i] : 0
            if l != r { return l < r }
        }
        return false
    }
}
