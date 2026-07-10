import Combine
import FieldAtlasCore
import Foundation

@MainActor
public final class PackageListViewModel: ObservableObject {
    public enum State: Equatable {
        case idle
        case loading
        case loaded([FieldMapPackage])
        case failed(String)
    }

    @Published public private(set) var state: State = .idle

    private let catalog: MapPackageCatalog

    public init(catalog: MapPackageCatalog = BundledMapCatalog()) {
        self.catalog = catalog
    }

    public func loadPackages() {
        state = .loading

        do {
            let packages = try catalog.packages()
            state = .loaded(packages)
        } catch {
            state = .failed(String(describing: error))
        }
    }
}
