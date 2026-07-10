import Foundation

public struct FieldMapPackage: Codable, Equatable, Sendable {
    public var identifier: String
    public var title: String
    public var source: MapSource
    public var layers: [MapLayer]

    public init(
        identifier: String,
        title: String,
        source: MapSource,
        layers: [MapLayer]
    ) {
        self.identifier = identifier
        self.title = title
        self.source = source
        self.layers = layers
    }

    public func validationDiagnostics() -> [MapPackageDiagnostic] {
        var diagnostics: [MapPackageDiagnostic] = []

        if identifier.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            diagnostics.append(.missingIdentifier)
        }

        if title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            diagnostics.append(.missingTitle)
        }

        if layers.isEmpty {
            diagnostics.append(.missingLayers)
        }

        if source.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            diagnostics.append(.missingSourceName)
        }

        return diagnostics
    }

    public var isValid: Bool {
        validationDiagnostics().isEmpty
    }
}
