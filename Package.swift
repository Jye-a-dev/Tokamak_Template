// swift-tools-version: 5.10

import PackageDescription

let package = Package(
  name: "App",
  platforms: [
    .macOS(.v13)
  ],
  products: [
    .executable(name: "App", targets: ["App"])
  ],
  dependencies: [
    .package(url: "https://github.com/TokamakUI/Tokamak", branch: "main"),
    .package(url: "https://github.com/swiftwasm/JavaScriptKit.git", "0.15.0"..<"0.21.0"),
    .package(url: "https://github.com/swiftwasm/carton", from: "1.1.3"),
  ],
  targets: [
    .executableTarget(
      name: "App",
      dependencies: [
        .product(name: "TokamakShim", package: "Tokamak"),
        .product(
          name: "JavaScriptKit",
          package: "JavaScriptKit",
          condition: .when(platforms: [.wasi])
        ),
        .product(
          name: "JavaScriptEventLoop",
          package: "JavaScriptKit",
          condition: .when(platforms: [.wasi])
        ),
      ],
      resources: [
        .copy("Resources/assets"),
        .copy("Resources/favicon.svg"),
      ]
    )
  ]
)
