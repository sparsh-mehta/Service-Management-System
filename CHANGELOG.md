# Changelog

## 0.3.0 - 2026-05-25

### Changed

- Simplified the main flow to Dashboard -> Sites -> Site Overview -> Project Details.
- Renamed page labels and actions to use clearer user-facing language.
- Added breadcrumbs and consistent back buttons across the site workflow.
- Reduced the Sites and Projects tables to the fields needed for quick scanning.
- Added clearer empty states for projects, contracts, SLA notes, PM schedules, and PM history.

## 0.2.0 - 2026-05-25

### Added

- Added dashboard flow from `Default.aspx` to `ManageSites.aspx`.
- Added searchable site list.
- Added site details page with project, SLA note, PM schedule, and PM history sections.
- Added add/edit site project page with contract management.
- Added local-only connection string setup with a committed example config.
- Added repository setup documentation.

### Changed

- Updated navigation to focus on the site/project workflow.
- Removed direct credentials from committed `Web.config`.

### Known Issues

- Build currently produces existing assembly binding warnings for several package versions.
- Authentication flow is still prototype-level.
