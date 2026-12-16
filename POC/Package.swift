// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "mcm-class7-poc",
    platforms: [.iOS(.v17)],
    targets: [
        .executableTarget(
            name: "mcm-class7-poc",
            path: ".",
            sources: ["main.swift"]
        )
    ]
)