// swift-tools-version:5.3

import Foundation
import PackageDescription

var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterCommonlisp",
    products: [
        .library(name: "TreeSitterCommonlisp", targets: ["TreeSitterCommonlisp"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterCommonlisp",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterCommonlispTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterCommonlisp",
            ],
            path: "bindings/swift/TreeSitterCommonlispTests"
        )
    ],
    cLanguageStandard: .c11
)
