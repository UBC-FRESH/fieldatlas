# FieldAtlas Roadmap

FieldAtlas follows the UBC-FRESH phase/task/subtask workflow. Phase identifiers
are stable planning handles. GitHub issue numbers should be added beside phases
and tasks once created.

## Phase 0: Repository Bootstrap

Status: complete

Branch: `feature/p0-bootstrap-scaffold`

Parent issue: #1

Goal: establish the public repository, governance contract, Swift package core,
initial tests, docs, CI, and issue workflow for the project.

Tasks:

- [x] P0.1 Repository governance scaffold (#5)
  - Add `AGENTS.md`, `ROADMAP.md`, `CHANGE_LOG.md`, contribution docs, license,
    and ignored local working areas.
  - Define public-safe language and avoid proprietary-product claims.
- [x] P0.2 Swift package baseline (#2)
  - Add a minimal `FieldAtlasCore` Swift package target.
  - Add package-backed tests for initial map package metadata behavior.
  - Keep the core independent of UIKit, SwiftUI, and MapKit until the app shell
    phase needs those dependencies.
- [x] P0.3 Documentation and planning baseline (#4)
  - Add project docs and a Phase 0 planning note.
  - Record current capabilities and explicit non-capabilities.
- [x] P0.4 CI and closeout (#3)
  - Add GitHub Actions CI for Swift package validation.
  - Create the Phase 0 GitHub issue set.
  - Open the Phase 0 pull request once scaffold validation is complete.

Acceptance criteria:

- `swift test` passes on a Swift-capable machine or the local blocker is
  reported clearly.
- GitHub parent and task issues exist for the Phase 0 scaffold.
- The Phase 0 branch has a PR back to `main`.
- `CHANGE_LOG.md` records the bootstrap summary.

## Phase 1: iOS App Shell

Status: active

Branch: `feature/p1-ios-app-shell`

Parent issue: #7

Goal: create the native iPhone app target and first usable offline-map browsing
surface.

Tasks:

- [ ] P1.1 Native app source scaffold (#9)
  - Add SwiftUI app source under `app/fieldatlas_ios`.
  - Keep app code thin over `FieldAtlasCore` and app-shell view models.
  - Document Mac/Xcode validation constraints.
- [ ] P1.2 Bundled sample package catalog (#8)
  - Add a public-safe synthetic sample map package manifest.
  - Add catalog/loader code that returns `FieldMapPackage` metadata.
  - Cover successful sample loading in tests.
- [ ] P1.3 Browse/detail/viewer SwiftUI flow (#11)
  - Add package list, package detail, and map viewer placeholder views.
  - Show selected package and layer metadata without claiming real map
    rendering.
- [ ] P1.4 Validation, docs, and closeout (#10)
  - Update docs, planning notes, changelog, and CI for the app shell.
  - Open and close out the Phase 1 PR after checks pass.

## Phase 2: Map Package Format

Status: planned

Goal: define the first open FieldAtlas map package contract.

Candidate tasks:

- Define manifest schema and validation diagnostics.
- Add public-safe sample package fixtures.
- Decide initial raster/georeferencing format support.
- Add import/export tests for package metadata.

## Phase 3: Offline Map Viewer

Status: planned

Goal: render offline map content with visible georeferencing and user location
behavior.

Candidate tasks:

- Add map renderer spike.
- Add location permission and privacy model.
- Add offline package storage.
- Add representative simulator and device smoke tests.

## Detailed Next Steps Notes

1. Implement P1 on `feature/p1-ios-app-shell` with parent issue #7 and child
   issues #9, #8, #11, and #10.
2. Keep the app shell focused on bundled sample package browsing, detail, and a
   non-rendering viewer placeholder.
3. Validate app-shell source through macOS CI where local Windows validation is
   not available.
4. Leave real map rendering, geospatial parsing, package import/storage, and
   location permissions for later phases.
