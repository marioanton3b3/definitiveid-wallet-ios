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
                 .upToNextMajor(from: "2.6.6")),
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 .exactItem("5.6.4")),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 .upToNextMajor(from: "0.14.1")),
        /*.package(url: "https://github.com/groue/GRDB.swift.git",
                 .upToNextMajor(from: "5.26.1")),*/
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 .upToNextMajor(from: "4.0.0")),
        .package(url: "https://github.com/jackiehu/SwiftLog.git",
                 branch: "master"),
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 branch: "main"),
        /*.package(url: "https://github.com/dagronf/QRCode.git",
                 branch: "main")*/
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
                "Alamofire",
                .product(name: "SQLite", package: "SQLite.swift"),
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                //.product(name: "SwiftLog", package: "SwiftLog"),
                .product(name: "Gzip", package: "GzipSwift"),
                //.product(name: "Alamofire", package: "Alamofire"),
                
                /*.product(name: "SQLite", package: "SQLite.swift"),
                .product(name: "GRDB", package: "GRDB.swift"),
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                //.product(name: "SwiftLog", package: "SwiftLog"),
                .product(name: "Gzip", package: "GzipSwift"),
                .product(name: "QRCode", package: "QRCode")*/
            ]
        )
    ]
)
