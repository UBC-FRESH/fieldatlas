# Change Log

Entries are newest last.

## 2026-07-09

- Started the public `UBC-FRESH/fieldatlas` repository as an offline
  georeferenced iPhone map app project with UBC-FRESH governance, Swift package
  baseline, docs, planning notes, tests, CI, and Phase 0 roadmap scaffold.
- Opened PR #6 for the Phase 0 scaffold from
  `feature/p0-bootstrap-scaffold`, verified `git diff --check` locally, noted
  that `swift test` was unavailable on the Windows host, and confirmed the
  macOS GitHub Actions Swift package check passed.
- Activated Phase 1 on `feature/p1-ios-app-shell` with parent issue #7 and
  child issues #9, #8, #11, and #10 to build the first native iOS app shell
  around bundled sample map package browsing.
- Added the Phase 1 app-shell implementation: a `FieldAtlasAppShell` SwiftPM
  target, native SwiftUI app entrypoint source, bundled synthetic sample package
  manifest, catalog/view-model code, package list/detail/viewer placeholder
  views, app-shell tests, docs updates, and a CI build step for the app-shell
  target.
- Confirmed PR #12 macOS CI passed for `swift build --target FieldAtlasAppShell`
  and `swift test`; local Swift validation remains unavailable on the Windows
  host.
