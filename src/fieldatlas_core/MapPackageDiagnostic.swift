public enum MapPackageDiagnostic: String, Codable, Equatable, Sendable {
    case missingIdentifier
    case missingTitle
    case missingSourceName
    case missingLayers
}
