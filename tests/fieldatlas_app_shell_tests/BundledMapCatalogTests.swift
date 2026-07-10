import FieldAtlasCore
import XCTest

@testable import FieldAtlasAppShell

final class BundledMapCatalogTests: XCTestCase {
    func testBundledCatalogLoadsSyntheticPackage() throws {
        let packages = try BundledMapCatalog().packages()

        XCTAssertEqual(packages.count, 1)
        XCTAssertEqual(packages[0].identifier, "sample-forest-walk")
        XCTAssertEqual(packages[0].title, "Sample Forest Walk")
        XCTAssertEqual(packages[0].source.name, "FieldAtlas synthetic fixture")
        XCTAssertEqual(packages[0].layers.count, 2)
        XCTAssertTrue(packages[0].isValid)
    }

    @MainActor
    func testViewModelLoadsPackagesFromCatalog() {
        let viewModel = PackageListViewModel(catalog: FixtureCatalog())

        viewModel.loadPackages()

        XCTAssertEqual(viewModel.state, .loaded(FixtureCatalog.packageList))
    }
}

private struct FixtureCatalog: MapPackageCatalog {
    static let packageList = [
        FieldMapPackage(
            identifier: "fixture-map",
            title: "Fixture Map",
            source: MapSource(name: "Fixture Source"),
            layers: [
                MapLayer(
                    identifier: "fixture-layer",
                    title: "Fixture Layer",
                    contentKind: .georeferencedRaster
                ),
            ]
        ),
    ]

    func packages() throws -> [FieldMapPackage] {
        Self.packageList
    }
}
