import Foundation
import XCTest

@testable import FieldAtlasCore

final class FieldMapPackageTests: XCTestCase {
    func testValidPackageHasNoDiagnostics() {
        let package = FieldMapPackage(
            identifier: "sample-map",
            title: "Sample Map",
            source: MapSource(name: "Synthetic fixture"),
            layers: [
                MapLayer(
                    identifier: "sample-raster",
                    title: "Sample raster",
                    contentKind: .georeferencedRaster
                ),
            ]
        )

        XCTAssertTrue(package.validationDiagnostics().isEmpty)
        XCTAssertTrue(package.isValid)
    }

    func testInvalidPackageReportsMissingRequiredFields() {
        let package = FieldMapPackage(
            identifier: " ",
            title: "",
            source: MapSource(name: ""),
            layers: []
        )

        XCTAssertEqual(package.validationDiagnostics(), [
            .missingIdentifier,
            .missingTitle,
            .missingLayers,
            .missingSourceName,
        ])
        XCTAssertFalse(package.isValid)
    }

    func testPackageMetadataRoundTripsThroughJson() throws {
        let package = FieldMapPackage(
            identifier: "roundtrip-map",
            title: "Roundtrip Map",
            source: MapSource(
                name: "Synthetic fixture",
                citation: "FieldAtlas test fixture",
                url: URL(string: "https://example.org/maps/roundtrip")
            ),
            layers: [
                MapLayer(
                    identifier: "roundtrip-raster",
                    title: "Roundtrip raster",
                    contentKind: .georeferencedRaster
                ),
            ]
        )

        let data = try JSONEncoder().encode(package)
        let decoded = try JSONDecoder().decode(FieldMapPackage.self, from: data)

        XCTAssertEqual(decoded, package)
    }
}
