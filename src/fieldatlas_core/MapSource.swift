import Foundation

public struct MapSource: Codable, Equatable, Sendable {
    public var name: String
    public var citation: String?
    public var url: URL?

    public init(name: String, citation: String? = nil, url: URL? = nil) {
        self.name = name
        self.citation = citation
        self.url = url
    }
}
