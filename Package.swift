// swift-tools-version:6.0
// SPDX-License-Identifier: GPL-3.0-or-later — Copyright (C) 2026 jeremdevgit — voir LICENSE
import PackageDescription

let package = Package(
    name: "Ludotheque",
    platforms: [.macOS(.v14)],
    targets: [
        .executableTarget(
            name: "Ludotheque",
            path: "Sources/Ludotheque",
            linkerSettings: [.linkedLibrary("sqlite3")]
        )
    ]
)
