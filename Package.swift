// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "UtilityToMe",
    platforms: [.macOS(.v14)],
    targets: [
        // Auswahl der Version und App-Liste, testbar und ohne Oberfläche.
        .target(name: "UtilityCore"),
        // Startfenster, bleibt dünn.
        .executableTarget(name: "UtilityToMeApp", dependencies: ["UtilityCore"]),
        .testTarget(name: "UtilityCoreTests", dependencies: ["UtilityCore"]),
        .testTarget(name: "UtilityToMeAppTests", dependencies: ["UtilityToMeApp", "UtilityCore"]),
    ]
)
