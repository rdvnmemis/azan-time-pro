// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AzanTimePro",
    platforms: [.iOS(.v17)],
    dependencies: [
        .package(url: "https://github.com/batoulapps/adhan-swift", from: "1.4.0"),
    ],
    targets: [
        .target(
            name: "AzanTimePro",
            dependencies: [
                .product(name: "Adhan", package: "adhan-swift"),
            ],
            path: "AzanTimePro"
        ),
    ]
)
