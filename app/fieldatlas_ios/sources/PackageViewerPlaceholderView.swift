import FieldAtlasCore
import SwiftUI

public struct PackageViewerPlaceholderView: View {
    private let package: FieldMapPackage
    private let placeholderMessage = """
    This screen confirms package selection and metadata flow. Real map rendering, \
    georeferencing, and location behavior are planned for later phases.
    """

    public init(package: FieldMapPackage) {
        self.package = package
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Label("Viewer placeholder", systemImage: "map")
                .font(.title2)
                .fontWeight(.semibold)

            Text(package.title)
                .font(.headline)

            Text(placeholderMessage)
                .font(.body)
                .foregroundStyle(.secondary)

            Divider()

            VStack(alignment: .leading, spacing: 8) {
                Text("Layers")
                    .font(.headline)

                ForEach(package.layers, id: \.identifier) { layer in
                    Label(layer.title, systemImage: "square.stack.3d.up")
                }
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Viewer")
    }
}
