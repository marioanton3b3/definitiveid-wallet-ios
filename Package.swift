// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DefinitiveID",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "DefinitiveID",
            targets: ["DefinitiveID"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Boilertalk/secp256k1.swift",
                 revision: "0.1.7"),
        .package(url: "https://github.com/daltoniam/Starscream.git",
                 .upToNextMajor(from: "4.0.4")),
        .package(url: "https://github.com/WiseTrust/web3swift",
                 branch: "3.2.1_fixed"),
        /*.package(url: "https://github.com/web3swift-team/web3swift",
                 exact: "3.1.1"),*/
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 exact: "4.0.1"),
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 exact: "5.9.1"),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 exact: "0.15.0"),
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 exact: "6.0.1"),
        /*.package(url: "https://github.com/Kitura/Swift-JWT.git",
                 .exactItem("4.0.1")),
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 .exactItem("5.9.1")),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 .exactItem("0.15.0")),
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 .exactItem("6.0.1")),*/
    ],
    targets: [
        .binaryTarget(
            name: "DefinitiveIDWalletLibrary",
            path: "Sources/DefinitiveID/Frameworks/DefinitiveIDWalletLibrary.xcframework"),
        .target(
            name: "DefinitiveID",
            dependencies: [
                "DefinitiveIDWalletLibrary",
                .product(name: "secp256k1", package: "secp256k1.swift"),
                "web3swift",
                .product(name: "Starscream", package: "Starscream"),
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "SQLite", package: "SQLite.swift"),
                .product(name: "Gzip", package: "GzipSwift"),
            ]
        )
    ]
)
