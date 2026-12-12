// swift-tools-version:6.0
// SPDX-License-Identifier: GPL-3.0-or-later — Copyright (C) 2026 jeremdevgit — voir LICENSE
import PackageDescription

let package = Package(
    name: "Ludotheque",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(url: "https://github.com/sparkle-project/Sparkle", exact: "2.10.1")
    ],
    targets: [
        .executableTarget(
            name: "Ludotheque",
            dependencies: [.product(name: "Sparkle", package: "Sparkle")],
            path: "Sources/Ludotheque",
            linkerSettings: [
                .linkedLibrary("sqlite3"),
                // Sparkle.framework is copied into Contents/Frameworks by scripts/build-app.sh.
                .unsafeFlags(["-Xlinker", "-rpath", "-Xlinker", "@executable_path/../Frameworks"])
            ]
        )
    ]
)
