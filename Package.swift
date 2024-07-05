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
                 .exactItem("4.0.4")),
        .package(url: "https://github.com/web3swift-team/web3swift.git",
                 .exactItem("3.2.1")),
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 .upToNextMajor(from: "4.0.1")),
        .package(url: "https://github.com/ZipArchive/ZipArchive.git",
                 .exactItem("2.4.3")),
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 .exactItem("5.9.1")),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 .upToNextMajor(from: "0.15.0")),
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 .upToNextMajor(from: "6.0.1")),
        .package(url: "https://github.com/apple/swift-log.git",
                 .exactItem("1.5.4")),
        .package(url: "https://github.com/krzyzanowskim/CryptoSwift.git",
                 .upToNextMajor(from: "1.5.1")),
        .package(url: "https://github.com/mxcl/PromiseKit.git",
                 .upToNextMajor(from: "1.0.0")),
        .package(url: "https://github.com/Kitura/BlueRSA.git",
                 .upToNextMajor(from: "1.0.201")),
        .package(url: "https://github.com/Kitura/BlueECC.git",
                 .upToNextMajor(from: "1.0.201")),
        .package(url: "https://github.com/Kitura/BlueCryptor.git",
                 .upToNextMajor(from: "2.0.2")),
        .package(url: "https://github.com/Kitura/KituraContracts.git",
                 .upToNextMajor(from: "2.0.1")),
        .package(url: "https://github.com/Kitura/LoggerAPI.git",
                 .upToNextMajor(from: "2.0.0")),
        .package(url: "https://github.com/attaswift/BigInt.git",
                 .exactItem(from: "5.3.0")),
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
                .product(name: "web3swift", package: "Web3swift"),
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                .product(name: "ZipArchive", package: "ZipArchive"),
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "SQLite", package: "SQLite.swift"),
                .product(name: "Gzip", package: "GzipSwift"),
                .product(name: "Logging", package: "swift-log"),
                .product(name: "CryptoSwift", package: "CryptoSwift"),
                .product(name: "PromiseKit", package: "PromiseKit"),
                .product(name: "BlueRSA", package: "BlueRSA"),
                .product(name: "BlueECC", package: "BlueECC"),
                .product(name: "BlueCryptor", package: "BlueCryptor"),
                .product(name: "KituraContracts", package: "KituraContracts"),
                .product(name: "LoggerAPI", package: "LoggerAPI"),
                .product(name: "BigInt", package: "BigInt"),
            ]
        )
    ]
)
