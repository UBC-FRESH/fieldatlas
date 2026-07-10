# Phase 0 Bootstrap Notes

Date: 2026-07-09

## Goal

Create a public UBC-FRESH repository for FieldAtlas with enough structure to
support disciplined iPhone app development without over-claiming current app
capability.

## Initial Scope

- Public repository and adjacent local checkout.
- UBC-FRESH governance files.
- Swift Package Manager core target.
- Tests for initial map package metadata behavior.
- CI for Swift package validation.
- Roadmap and changelog baseline.

## Out Of Scope

- Native Xcode project generation from this Windows host.
- Production iOS UI.
- Map rendering.
- Geospatial PDF parsing.
- GPS/location permission behavior.
- Proprietary app compatibility claims.

## Open Decisions

- First supported package format.
- Whether the initial renderer uses MapKit overlays, a tiled raster surface, or
  a custom renderer.
- How imported packages should be stored and shared on device.
- Minimum supported iOS version after first simulator validation.
