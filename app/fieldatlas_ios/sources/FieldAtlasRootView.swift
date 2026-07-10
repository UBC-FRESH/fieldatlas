import SwiftUI

public struct FieldAtlasRootView: View {
    @StateObject private var viewModel: PackageListViewModel

    @MainActor
    public init() {
        _viewModel = StateObject(wrappedValue: PackageListViewModel())
    }

    @MainActor
    public init(viewModel: PackageListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    public var body: some View {
        NavigationStack {
            PackageListView(viewModel: viewModel)
        }
        .task {
            viewModel.loadPackages()
        }
    }
}
