// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "ModuleAliasExample",
    platforms: [
        .iOS(.v26),
        .macOS(.v15),
    ],
    products: [
        .library(name: "ModuleAliasExample", targets: ["ModuleAliasExample"]),
    ],
    dependencies: [
        .package(url: "https://github.com/cybozu/Calculator", branch: "main"),
    ],
    targets: [
        .target(
            name: "Calculator"
        ),
        .target(
            name: "ModuleAliasExample",
            dependencies: [
                .product(
                    name: "Calculator",
                    package: "Calculator",
                    moduleAliases: ["Calculator": "CalculatorLibs"]
                ),
                .target(name: "Calculator")
            ]
        ),
    ]
)
