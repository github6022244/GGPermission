// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "GGPermission",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "GGPermissionCore", targets: ["GGPermissionCore"]),
        .library(name: "GGPermissionPhoto", targets: ["GGPermissionPhoto"]),
        .library(name: "GGPermissionCamera", targets: ["GGPermissionCamera"]),
        .library(name: "GGPermissionLocation", targets: ["GGPermissionLocation"]),
        .library(name: "GGPermissionMicrophone", targets: ["GGPermissionMicrophone"]),
        .library(name: "GGPermissionContacts", targets: ["GGPermissionContacts"]),
        .library(name: "GGPermissionNotification", targets: ["GGPermissionNotification"]),
        .library(name: "GGPermissionCalendar", targets: ["GGPermissionCalendar"]),
        .library(name: "GGPermissionBluetooth", targets: ["GGPermissionBluetooth"]),
        .library(name: "GGPermissionHealth", targets: ["GGPermissionHealth"]),
    ],
    dependencies: [
        // 依赖你的私有库 GGWindowManager，这里填写 GGWindowManager 的包地址
        .package(url: "https://github.com/github6022244/GGWindowManager.git", from: "1.0.0"),
    ],
    targets: [
        .target(
            name: "GGPermissionCore",
            dependencies: [
                .product(name: "GGWindowManager", package: "GGWindowManager")
            ],
            path: "GGPermission/Classes/Core",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionPhoto",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Photo",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionCamera",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Camera",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionLocation",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Location",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionMicrophone",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Microphone",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionContacts",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Contacts",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionNotification",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Notification",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionCalendar",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Calendar",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionBluetooth",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Bluetooth",
            publicHeadersPath: "."
        ),
        .target(
            name: "GGPermissionHealth",
            dependencies: [.target(name: "GGPermissionCore")],
            path: "GGPermission/Classes/Health",
            publicHeadersPath: "."
        )
    ]
)
