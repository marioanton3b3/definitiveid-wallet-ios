// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DefinitiveIDWalletLibraryIOS",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "DefinitiveIDWalletLibraryIOS",
            targets: ["DefinitiveIDWalletLibraryIOS"]),
    ],
    dependencies: [
        .package(url: "https://github.com/web3swift-team/web3swift.git",
                 .upToNextMajor(from: "3.0.0")),
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 .upToNextMajor(from: "5.8.1")),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 .upToNextMajor(from: "0.14.1")),
        .package(url: "https://github.com/groue/GRDB.swift.git",
                 .upToNextMajor(from: "6.23.0")),
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 .upToNextMajor(from: "4.0.0")),
        .package(url: "https://github.com/jackiehu/SwiftLog.git",
                 branch: "master"),
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 branch: "main"),
        .package(url: "https://github.com/dagronf/QRCode.git",
                 branch: "main")
    ],
    targets: [
        .binaryTarget(name: "DefinitiveIDWalletLibraryIOS",
                      url: "https://github.com/WiseTrust/DefinitiveIDWalletLibraryIOS/releases/download/v5.1.0.2/DefinitiveIDWalletLibrary.xcframework.zip",
                      checksum: "6160c61a7d55f165920c329ac7d1ae4823b3183cc645163a6163772d8c9f6ae9")
    ]
)
