// swift-tools-version: 6.3

// © 2026 John Gary Pusey (see LICENSE.md)

import PackageDescription

let swiftSettings: [SwiftSetting] = [.defaultIsolation(nil),
                                     .enableUpcomingFeature("ExistentialAny"),
                                     .enableUpcomingFeature("ImmutableWeakCaptures"),
                                     .enableUpcomingFeature("InferIsolatedConformances"),
                                     .enableUpcomingFeature("InternalImportsByDefault"),
                                     .enableUpcomingFeature("MemberImportVisibility"),
                                     .enableUpcomingFeature("NonisolatedNonsendingByDefault")]

let package = Package(name: "IvorInstrument",
                      platforms: [.iOS(.v18),
                                  .macOS(.v15)],
                      products: [.library(name: "IvorInstrument",
                                          targets: ["IvorInstrument"])],
                      dependencies: [.package(url: "https://github.com/eBardX/IvorTiming.git",
                                              .upToNextMajor(from: "0.24.0")),
                                     .package(url: "https://github.com/eBardX/IvorTuning.git",
                                              .upToNextMajor(from: "0.19.0")),
                                     .package(url: "https://github.com/eBardX/XestiTools.git",
                                              .upToNextMajor(from: "10.1.0"))],
                      targets: [.target(name: "IvorInstrument",
                                        dependencies: [.product(name: "IvorTiming",
                                                                package: "IvorTiming"),
                                                       .product(name: "IvorTuning",
                                                                package: "IvorTuning"),
                                                       .product(name: "XestiTools",
                                                                package: "XestiTools")],
                                        exclude: ["Harp/HARP_NOTES.md"],
                                        swiftSettings: swiftSettings),
                                .testTarget(name: "IvorInstrumentTests",
                                            dependencies: [.target(name: "IvorInstrument"),
                                                           .product(name: "XestiTools",
                                                                    package: "XestiTools")],
                                            swiftSettings: swiftSettings)],
                      swiftLanguageModes: [.v6])
