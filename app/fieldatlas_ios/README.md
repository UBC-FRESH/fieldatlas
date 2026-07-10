# FieldAtlas iOS App Shell

This directory contains the Phase 1 native iOS app-shell source.

The SwiftUI views, view model, and bundled sample package catalog live under
`sources/` and are compiled by Swift Package Manager as `FieldAtlasAppShell`.
That target imports `FieldAtlasCore`, so the app shell exercises the same map
package metadata contracts as the core package.

The `app/FieldAtlasApp.swift` file is the native SwiftUI app entrypoint intended
for the future Xcode app target. Phase 1 does not yet commit an Xcode project
because this tranche is being built from a Windows host without local Xcode or
simulator validation.

Current supported flow:

- load bundled public-safe sample package metadata;
- list available packages;
- inspect source, layer, and diagnostic metadata; and
- open a non-rendering viewer placeholder for the selected package.

Out of scope for Phase 1:

- real map rendering;
- geospatial PDF parsing;
- user-selected package import;
- persistent offline package storage; and
- GPS/location permissions.
