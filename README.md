# FieldAtlas

FieldAtlas is an early-stage UBC-FRESH project for a free iPhone field map app
built around offline, georeferenced map packages.

The project goal is practical: help field users load trusted public map
packages, inspect their current location against those maps while offline, and
carry reproducible metadata about where each map came from. FieldAtlas is not a
clone of any proprietary product. It is a clean implementation focused on open
formats, public-safe examples, and workflow discipline.

## Current Status

This repository has completed Phase 0 bootstrap and is developing the Phase 1
iOS app shell. It currently contains:

- a Swift Package Manager core library under `src/fieldatlas_core`;
- a Swift Package Manager app-shell library under `app/fieldatlas_ios/sources`;
- package-backed tests under `tests/`;
- a native SwiftUI app entrypoint under `app/fieldatlas_ios/app`;
- a bundled synthetic sample package manifest;
- project governance in `AGENTS.md`, `ROADMAP.md`, and `CHANGE_LOG.md`;
- planning notes under `planning/`;
- lightweight documentation under `docs/`; and
- GitHub Actions CI for Swift package validation.

The Phase 1 app shell can load bundled sample package metadata, list packages,
show package details, and open a non-rendering viewer placeholder. It does not
yet include real map rendering, location tracking, user-selected package import,
or geospatial PDF parsing. Those surfaces are roadmap work, not current
capabilities.

## Development

On a machine with Swift installed:

```bash
swift test
```

The package currently validates `FieldAtlasCore` and the SwiftUI app-shell
target. A real simulator/device run requires a Mac/Xcode lane and a committed
Xcode app target.

## Repository Workflow

FieldAtlas follows the UBC-FRESH phase/task/subtask workflow used by adjacent
projects:

- `ROADMAP.md` is the active plan and issue tracker map.
- `CHANGE_LOG.md` records the append-only project narrative.
- `planning/` contains focused design notes.
- One active roadmap phase should map to one parent GitHub issue and one
  feature branch.
- Material implementation should keep roadmap notes, issue bodies, commits,
  pull requests, and changelog entries synchronized.
