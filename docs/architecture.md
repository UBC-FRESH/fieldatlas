# Architecture Notes

FieldAtlas should keep the native app, map package contract, and map rendering
surface separated enough that each can be tested directly.

Initial boundaries:

- `FieldAtlasCore` owns package metadata, validation diagnostics, and format
  contracts.
- `FieldAtlasAppShell` owns package browsing views, app-shell view models, and
  bundled sample catalog loading.
- The future Xcode iOS app target owns device packaging, permissions, local
  storage integration, and device-specific behavior.
- Renderer and georeferencing support should enter through explicit roadmap
  phases after the first package contract is defined.

Privacy and provenance are first-class requirements. Location handling, imported
packages, and source metadata must be visible enough for field users and
project maintainers to understand what was used offline.

Phase 1 deliberately uses a non-rendering viewer placeholder. The placeholder
confirms navigation and metadata flow without implying that raster display,
georeferencing, or GPS behavior has been implemented.
