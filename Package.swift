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
        .package(url: "https://github.com/daltoniam/Starscream.git",
                 .upToNextMajor(from: "4.0.4")),
        .package(url: "https://github.com/web3swift-team/web3swift.git",
                 .upToNextMajor(from: "3.0.0")),
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 .exactItem("4.0.1")),
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 .exactItem("5.9.1")),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 .exactItem("0.15.0")),
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 .exactItem("6.0.1")),
        .package(url: "https://github.com/Boilertalk/secp256k1.swift.git",
                 .upToNextMajor(from: "0.1.0")),
    ],
    targets: [
        .binaryTarget(
            name: "DefinitiveIDWalletLibrary",
            path: "Sources/DefinitiveID/Frameworks/DefinitiveIDWalletLibrary.xcframework"),
        .target(
            name: "DefinitiveID",
            dependencies: [
                "DefinitiveIDWalletLibrary",
                .product(name: "Starscream", package: "Starscream"),
                //.product(name: "secp256k1", package: "secp256k1.swift"),
                .product(name: "web3swift", package: "Web3swift"),
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "SQLite", package: "SQLite.swift"),
                .product(name: "Gzip", package: "GzipSwift"),
            ]
        )
    ]
)
