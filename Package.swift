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
        /*.package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 .upToNextMajor(from: "0.14.1")),
        .package(url: "https://github.com/groue/GRDB.swift.git",
                 .upToNextMajor(from: "6.23.0")),
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 .upToNextMajor(from: "4.0.0")),
        /*.package(url: "https://github.com/jackiehu/SwiftLog.git",
                 branch: "master"),*/
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 branch: "main"),
        .package(url: "https://github.com/dagronf/QRCode.git",
                 branch: "main")*/
    ],
    targets: [
        .binaryTarget(name: "DefinitiveIDWalletLibrary",
                      url: "https://www.atalayasoft.com/wp-admin/DefinitiveIDWalletLibrary.xcframework.zip",
                      /*url: "https://WiseTrust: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@github.com/WiseTrust/DefinitiveIDWalletLibraryIOS/releases/download/v5.1.0.2/DefinitiveIDWalletLibrary.xcframework.zip",*/
                      checksum: "3b29f3dcacd257cd2e67174fee26cc9f8c648c170d2ceb8ca5e0f1c933b4af0d"),
        .target(
            name: "DefinitiveID",
            dependencies: [
                "DefinitiveIDWalletLibrary",
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "Starscream", package: "Starscream"),
                .product(name: "web3swift", package: "Web3swift"),
                /*.product(name: "SQLite", package: "SQLite.swift"),
                .product(name: "GRDB", package: "GRDB.swift"),
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                //.product(name: "SwiftLog", package: "SwiftLog"),
                .product(name: "Gzip", package: "GzipSwift"),
                .product(name: "QRCode", package: "QRCode")*/
            ],
            path: "Sources"
        )
    ]
)
