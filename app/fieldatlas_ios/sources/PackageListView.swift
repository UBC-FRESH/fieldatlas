import FieldAtlasCore
import SwiftUI

public struct PackageListView: View {
    @ObservedObject private var viewModel: PackageListViewModel

    public init(viewModel: PackageListViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        Group {
            switch viewModel.state {
            case .idle, .loading:
                ProgressView("Loading map packages")
            case .loaded(let packages):
                List(packages, id: \.identifier) { package in
                    NavigationLink {
                        PackageDetailView(package: package)
                    } label: {
                        PackageRow(package: package)
                    }
                }
            case .failed(let message):
                VStack(spacing: 12) {
                    Image(systemName: "externaldrive.badge.exclamationmark")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text("Map packages unavailable")
                        .font(.headline)
                    Text(message)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .multilineTextAlignment(.center)
                .padding()
            }
        }
        .navigationTitle("FieldAtlas")
    }
}

private struct PackageRow: View {
    let package: FieldMapPackage

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(package.title)
                .font(.headline)
            Text(package.source.name)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text("\(package.layers.count) layer\(package.layers.count == 1 ? "" : "s")")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
