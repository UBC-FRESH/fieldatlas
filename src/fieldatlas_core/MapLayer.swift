import Foundation

public struct MapLayer: Codable, Equatable, Sendable {
    public enum ContentKind: String, Codable, Equatable, Sendable {
        case georeferencedRaster
        case vectorOverlay
        case annotation
    }

    public var identifier: String
    public var title: String
    public var contentKind: ContentKind

    public init(identifier: String, title: String, contentKind: ContentKind) {
        self.identifier = identifier
        self.title = title
        self.contentKind = contentKind
    }
}
