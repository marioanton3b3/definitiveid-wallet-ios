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
        .package(url: "https://github.com/marioanton3b3/web3swift.git",
                 branch: "develop"),
        .package(url: "https://github.com/Kitura/Swift-JWT.git",
                 exact: "4.0.1"),
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 exact: "5.9.1"),
        .package(url: "https://github.com/stephencelis/SQLite.swift.git",
                 exact: "0.15.0"),
        .package(url: "https://github.com/1024jp/GzipSwift.git",
                 exact: "6.0.1"),
        .package(url: "https://github.com/AndyQ/NFCPassportReader.git",
                 exact: "2.1.1"),
    ],
    targets: [
        .binaryTarget(
            name: "DefinitiveIDWalletLibrary",
            path: "Sources/DefinitiveID/Frameworks/DefinitiveIDWalletLibrary.xcframework"),
        /*.binaryTarget(
            name: "ImageProcessing",
            path: "Sources/DefinitiveID/Frameworks/ImageProcessing.xcframework"
        ),
        .binaryTarget(
            name: "VDDocumentCapture",
            path: "Sources/DefinitiveID/Frameworks/VDDocumentCapture.xcframework"
        ),
        .binaryTarget(
            name: "VDLibrary",
            path: "Sources/DefinitiveID/Frameworks/VDLibrary.xcframework"
        ),
        .binaryTarget(
            name: "VDPhotoSelfieCapture",
            path: "Sources/DefinitiveID/Frameworks/VDPhotoSelfieCapture.xcframework"
        ),
        .binaryTarget(
            name: "SSZipArchive",
            path: "Sources/DefinitiveID/Frameworks/SSZipArchive.xcframework"
        ),*/
        .target(
            name: "DefinitiveID",
            dependencies: [
                "DefinitiveIDWalletLibrary",
                "web3swift",
                .product(name: "SwiftJWT", package: "Swift-JWT"),
                .product(name: "Alamofire", package: "Alamofire"),
                .product(name: "SQLite", package: "SQLite.swift"),
                .product(name: "Gzip", package: "GzipSwift"),
                "NFCPassportReader",
                /*"ImageProcessing",
                "VDDocumentCapture",
                "VDLibrary",
                "VDPhotoSelfieCapture",
                "SSZipArchive"*/
            ]
        )
    ]
)
