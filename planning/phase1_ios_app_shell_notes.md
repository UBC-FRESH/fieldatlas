# Phase 1 iOS App Shell Notes

Date: 2026-07-09

## Goal

Create the first native FieldAtlas iPhone app shell and wire it to
`FieldAtlasCore` so a user can browse bundled public-safe sample map packages,
inspect package details, and open a non-rendering viewer placeholder.

## Implementation Boundary

This phase should produce app-shell source, not a full offline mapping engine.
The visible experience should make the future app shape tangible while keeping
unsupported capabilities explicit.

In scope:

- SwiftUI app entrypoint/source under `app/fieldatlas_ios`.
- Swift package compiled app-shell views/view models where practical.
- Bundled synthetic package manifest.
- Package list, detail, and viewer placeholder flow.
- CI coverage for Swift package and app-shell source on macOS.

Out of scope:

- Real map rendering.
- Geospatial PDF parsing.
- GPS/location permission behavior.
- User-selected package import and persistent storage.
- App Store packaging.

## Validation Notes

The current Windows host does not provide Swift or Xcode. Local validation is
limited to text and Git checks from this environment. GitHub-hosted macOS CI is
the authoritative compile/test check until a Mac/Xcode local lane is available.

## Outcome

Phase 1 adds a SwiftPM-compiled `FieldAtlasAppShell` target, a native SwiftUI
app entrypoint source file, bundled synthetic sample package metadata, catalog
and view-model code, package list/detail/viewer placeholder views, and
app-shell tests.

PR #12 macOS CI passed `swift build --target FieldAtlasAppShell` and
`swift test`. Real simulator/device validation remains future work because this
phase does not yet commit an Xcode project or app bundle target.
