import FieldAtlasCore
import SwiftUI

public struct PackageDetailView: View {
    private let package: FieldMapPackage

    public init(package: FieldMapPackage) {
        self.package = package
    }

    public var body: some View {
        List {
            Section("Source") {
                LabeledContent("Name", value: package.source.name)

                if let citation = package.source.citation {
                    LabeledContent("Citation", value: citation)
                }

                if let url = package.source.url {
                    Link(url.absoluteString, destination: url)
                }
            }

            Section("Layers") {
                ForEach(package.layers, id: \.identifier) { layer in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(layer.title)
                            .font(.headline)
                        Text(layer.contentKind.rawValue)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 2)
                }
            }

            Section("Diagnostics") {
                if package.validationDiagnostics().isEmpty {
                    Label("Package metadata is valid", systemImage: "checkmark.seal")
                } else {
                    ForEach(package.validationDiagnostics(), id: \.rawValue) { diagnostic in
                        Label(diagnostic.rawValue, systemImage: "exclamationmark.triangle")
                    }
                }
            }

            Section {
                NavigationLink {
                    PackageViewerPlaceholderView(package: package)
                } label: {
                    Label("Open viewer", systemImage: "map")
                }
            }
        }
        .navigationTitle(package.title)
    }
}
