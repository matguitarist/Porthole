// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Porthole",
    platforms: [.macOS(.v26)],
    dependencies: [
        // Sparkle updates, the language picker and window behavior, shared by my Mac apps. Brings Sparkle.
        .package(url: "https://github.com/matguitarist/AppShellKit", from: "0.5.0"),
        .package(url: "https://github.com/matguitarist/LogKit", from: "0.8.0"),
        .package(url: "https://github.com/matguitarist/ProcessKit", from: "0.5.0"),
        .package(url: "https://github.com/matguitarist/FileKit", from: "0.5.0"),
        .package(url: "https://github.com/matguitarist/AppTestKit", from: "0.4.0"),
    ],
    targets: [
        // Rules and data logic with no SwiftUI, so tests run without the app.
        .target(name: "PortholeKit", dependencies: [.product(name: "LogKit", package: "LogKit"), .product(name: "ProcessKit", package: "ProcessKit")]),
        .executableTarget(
            name: "Porthole",
            dependencies: ["PortholeKit", .product(name: "LogKitUI", package: "LogKit"),
                           .product(name: "AppShellDesign", package: "AppShellKit"),
                           .product(name: "AppShellUpdates", package: "AppShellKit"),
                           .product(name: "FileKit", package: "FileKit"), .product(name: "AppTestKit", package: "AppTestKit")],
            // App code runs on the main thread unless you say otherwise.
            swiftSettings: [.defaultIsolation(MainActor.self)],
            // Sparkle.framework sits in Contents/Frameworks (build.sh copies it).
            linkerSettings: [.unsafeFlags(["-Xlinker", "-rpath", "-Xlinker", "@executable_path/../Frameworks"])]
        ),
        .testTarget(name: "PortholeKitTests", dependencies: ["PortholeKit", .product(name: "LogKit", package: "LogKit"), .product(name: "ProcessKit", package: "ProcessKit")]),
    ]
)
