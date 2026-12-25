// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "AdSurgeADNAdapterForLevelPlay",
  platforms: [
    .iOS(.v12)
  ],
  products: [
    .library(
      name: "AdSurgeADNAdapterForLevelPlay",
      targets: ["AdSurgeADNAdapterForLevelPlayTarget"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/ODCFrontend/adsurge-adn-ios.git", exact: "2.1.0"),
    .package(
      url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package.git", "9.2.0"..<"99.0.0"),
  ],
  targets: [
    .target(
      name: "AdSurgeADNAdapterForLevelPlayTarget",
      dependencies: [
        .target(name: "AdSurgeADNAdapterForLevelPlay"),
        .product(name: "AdSurgeSDK", package: "adsurge-adn-ios"),
        .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
      ],
      path: "AdSurgeADNAdapterForLevelPlayTarget"
    ),
    .binaryTarget(
      name: "AdSurgeADNAdapterForLevelPlay",
      url:
        "https://github.com/ODCFrontend/adsurge-levelplay-adapter-ios/releases/download/2.1.0/AdSurgeADNAdapterForLevelPlay.zip",
      checksum: "95a3183ef2bacb25a7438809327c97fc6ebfa94fbe55e9f44a1a74b289525436"
    ),
  ]
)
