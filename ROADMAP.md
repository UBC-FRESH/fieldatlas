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

Status: planned

Goal: create the native iPhone app target and first usable offline-map browsing
surface.

Candidate tasks:

- Build a minimal SwiftUI app shell.
- Add package import flow for local bundled sample packages.
- Add a map list, map detail, and map viewer placeholder.
- Define simulator/device validation expectations.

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

1. Merge PR #6 after final review and keep parent issue #1 open until the merge
   is verified on `main`.
2. Start Phase 1 from current `main` with a parent issue and feature branch.
3. Create the native iOS app shell from a macOS/Xcode environment and wire it
   to `FieldAtlasCore`.
4. Keep first map-rendering, package-format, and location-permission work in
   later explicit phases.
