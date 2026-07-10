import FieldAtlasCore
import Foundation

public enum MapCatalogError: Error, Equatable, Sendable {
    case missingResource(String)
    case invalidPackage(String, [MapPackageDiagnostic])
}

public protocol MapPackageCatalog: Sendable {
    func packages() throws -> [FieldMapPackage]
}

public struct BundledMapCatalog: MapPackageCatalog {
    private let bundle: Bundle
    private let resourceName: String

    public init(resourceName: String = "sample_forest_walk_manifest") {
        self.bundle = .module
        self.resourceName = resourceName
    }

    public init(bundle: Bundle, resourceName: String = "sample_forest_walk_manifest") {
        self.bundle = bundle
        self.resourceName = resourceName
    }

    public func packages() throws -> [FieldMapPackage] {
        let package = try loadPackage(named: resourceName)
        return [package]
    }

    private func loadPackage(named name: String) throws -> FieldMapPackage {
        let url = bundle.url(forResource: name, withExtension: "json")
            ?? bundle.url(
                forResource: name,
                withExtension: "json",
                subdirectory: "resources"
            )

        guard let url else {
            throw MapCatalogError.missingResource(name)
        }

        let data = try Data(contentsOf: url)
        let package = try JSONDecoder().decode(FieldMapPackage.self, from: data)
        let diagnostics = package.validationDiagnostics()

        if diagnostics.isEmpty {
            return package
        }

        throw MapCatalogError.invalidPackage(package.identifier, diagnostics)
    }
}
