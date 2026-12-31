// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "elastic-elasticsearch",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Elastic Elasticsearch", targets: ["Elastic Elasticsearch"]),
        .library(name: "Elastic Elasticsearch HTTP Client", targets: ["Elastic Elasticsearch HTTP Client"]),
        .library(name: "Elastic Elasticsearch Test Support", targets: ["Elastic Elasticsearch Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Elastic Elasticsearch HTTP Client: the cluster's origin and the API key over http-client"),
        .trait(name: "Generator", description: "Elastic Elasticsearch Generator: writes the Generated folders from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/elastic-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Stream"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Elastic Elasticsearch",
            dependencies: [
                .target(name: "Elastic Elasticsearch Calls 1"),
                .target(name: "Elastic Elasticsearch Contracts 1"),
                .target(name: "Elastic Elasticsearch Contracts 2"),
                .target(name: "Elastic Elasticsearch Contracts 3"),
                .target(name: "Elastic Elasticsearch Contracts 4"),
                .target(name: "Elastic Elasticsearch Contracts 5"),
                .target(name: "Elastic Elasticsearch Contracts 6"),
                .target(name: "Elastic Elasticsearch Contracts 7"),
                .target(name: "Elastic Elasticsearch Contracts 8"),
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Elastic", package: "elastic-publications"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Calls 1",
            dependencies: [
                .target(name: "Elastic Elasticsearch Contracts 1"),
                .target(name: "Elastic Elasticsearch Contracts 2"),
                .target(name: "Elastic Elasticsearch Contracts 3"),
                .target(name: "Elastic Elasticsearch Contracts 4"),
                .target(name: "Elastic Elasticsearch Contracts 5"),
                .target(name: "Elastic Elasticsearch Contracts 6"),
                .target(name: "Elastic Elasticsearch Contracts 7"),
                .target(name: "Elastic Elasticsearch Contracts 8"),
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 1",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 2",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 3",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 4",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 5",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 6",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 7",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Contracts 8",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types"),
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Types",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .target(name: "Elastic Elasticsearch Types 6"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Types 1",
            dependencies: [
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Elastic", package: "elastic-publications"),
                .product(name: "Form", package: "form"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Types 2",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types 1"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Types 3",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Types 4",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Types 5",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Types 6",
            dependencies: [
                .target(name: "Elastic Elasticsearch Types 1"),
                .target(name: "Elastic Elasticsearch Types 2"),
                .target(name: "Elastic Elasticsearch Types 3"),
                .target(name: "Elastic Elasticsearch Types 4"),
                .target(name: "Elastic Elasticsearch Types 5"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch HTTP Client",
            dependencies: [
                .target(name: "Elastic Elasticsearch"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Elastic Elasticsearch Test Support",
            dependencies: [
                .target(name: "Elastic Elasticsearch")
            ]
        ),
        .executableTarget(
            name: "Elastic Elasticsearch Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Elastic Elasticsearch Tests",
            dependencies: [
                .target(name: "Elastic Elasticsearch"),
                .target(name: "Elastic Elasticsearch HTTP Client"),
                .target(name: "Elastic Elasticsearch Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .testTarget(
            name: "Elastic Elasticsearch Test Support Tests",
            dependencies: [
                .target(name: "Elastic Elasticsearch"),
                .target(name: "Elastic Elasticsearch Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
