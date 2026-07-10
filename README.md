# FieldAtlas

FieldAtlas is an early-stage UBC-FRESH project for a free iPhone field map app
built around offline, georeferenced map packages.

The project goal is practical: help field users load trusted public map
packages, inspect their current location against those maps while offline, and
carry reproducible metadata about where each map came from. FieldAtlas is not a
clone of any proprietary product. It is a clean implementation focused on open
formats, public-safe examples, and workflow discipline.

## Current Status

This repository is in Phase 0 bootstrap. It currently contains:

- a Swift Package Manager core library under `src/fieldatlas_core`;
- package-backed tests under `tests/fieldatlas_core_tests`;
- a placeholder iOS app shell note under `app/fieldatlas_ios`;
- project governance in `AGENTS.md`, `ROADMAP.md`, and `CHANGE_LOG.md`;
- planning notes under `planning/`;
- lightweight documentation under `docs/`; and
- GitHub Actions CI for Swift package validation.

The app does not yet include a shipped iOS UI, map renderer, location tracking,
or geospatial PDF parser. Those surfaces are roadmap work, not current
capabilities.

## Development

On a machine with Swift installed:

```bash
swift test
```

The core package intentionally starts with format-neutral map package metadata.
Native iOS UI, MapKit integration, and offline georeferencing behavior should be
added behind explicit roadmap phases and issues.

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
