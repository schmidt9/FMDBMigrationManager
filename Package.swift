// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FMDBMigrationManager",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "FMDBMigrationManager",
            targets: ["FMDBMigrationManager"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/ccgus/fmdb.git", exact: "2.7.12"),
    ],
    targets: [
        .target(
            name: "FMDBMigrationManager",
            dependencies: [
                .product(name: "FMDB", package: "fmdb"),
            ],
            path: "FMDBMigrationManager/Classes",
            sources: ["FMDBMigrationManager.m"],
            publicHeadersPath: "."
        ),
    ]
)
