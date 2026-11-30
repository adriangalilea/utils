// swift-tools-version: 6.2
import PackageDescription

// swift-utils pinned to the release the contract was last proven on. run.sh's
// LOCAL builds a copy of this probe whose pin is the checkout's path instead.
let package = Package(
    name: "probe",
    platforms: [.macOS(.v26)],
    dependencies: [.package(url: "https://github.com/adriangalilea/swift-utils", exact: "0.37.23")],
    targets: [
        .executableTarget(name: "probe", dependencies: [.product(name: "Log", package: "swift-utils")])
    ]
)
