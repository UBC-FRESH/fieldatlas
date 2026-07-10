import SwiftUI

public struct FieldAtlasRootView: View {
    @StateObject private var viewModel: PackageListViewModel

    public init(viewModel: PackageListViewModel = PackageListViewModel()) {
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
