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
            targets: [
                "DefinitiveID",
            ]
        ),
        .library(
            name: "DefinitiveIDCapture",
            targets: [
                "DefinitiveIDCapture"
            ]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/daltoniam/Starscream.git",
                 .exactItem("4.0.4")),
        .package(url: "https://github.com/web3swift-team/web3swift.git",
                 .upToNextMajor(from: "2.6.6")),
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 .upToNextMajor(from: "4.0.1")),
        /*.package(url: "https://github.com/ZipArchive/ZipArchive.git",
                 .exactItem("2.4.3")),*/
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 .exactItem("5.9.1")),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 .upToNextMajor(from: "0.15.0")),
        /*.package(url: "https://github.com/jackiehu/SwiftLog.git",
         .upToNextMajor(from: "0.8.0")),*/
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 .upToNextMajor(from: "6.0.1")),
        /*.package(url: "https://github.com/groue/GRDB.swift.git",
         .upToNextMajor(from: "5.26.1")),*/
        /*.package(url: "https://github.com/dagronf/QRCode.git",
         .upToNextMajor(from: "17.0.0"))*/
    ],
    targets: [
        .binaryTarget(
            name: "DefinitiveIDWalletLibrary",
            path: "Sources/DefinitiveID/Frameworks/DefinitiveIDWalletLibrary.xcframework"
        ),
        .target(
            name: "DefinitiveID",
            dependencies: [
                "DefinitiveIDWalletLibrary",
                .product(name: "Starscream", package: "Starscream"),
                .product(name: "web3swift", package: "Web3swift"),
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                //.product(name: "ZipArchive", package: "ZipArchive"),
                "Alamofire",
                .product(name: "SQLite", package: "SQLite.swift"),
                //.product(name: "SwiftLog", package: "SwiftLog"),
                .product(name: "Gzip", package: "GzipSwift"),
                //.product(name: "GRDB", package: "GRDB.swift"),
                //.product(name: "QRCode", package: "QRCode")
            ]
        ),
        .binaryTarget(
            name: "DefinitiveIDCaptureLibrary",
            path: "Sources/DefinitiveIDCapture/Frameworks/DefinitiveIDCaptureLibrary.xcframework"
        ),
        .target(
            name: "DefinitiveIDCapture",
            dependencies: [
                "DefinitiveIDCaptureLibrary"
            ]
        )
    ]
)
