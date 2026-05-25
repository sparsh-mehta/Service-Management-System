# Service Management System

ASP.NET Web Forms application for tracking service sites, site projects, contracts, SLA notes, and PM information.

## Current Flow

1. `Default.aspx` - dashboard entry point.
2. `ManageSites.aspx` - searchable site list.
3. `SiteDetails.aspx?siteId={id}` - selected site overview with projects, SLA notes, and PM information.
4. `AddEditSiteProject.aspx?siteId={id}` - add a new project for a site.
5. `AddEditSiteProject.aspx?projectId={id}` - edit an existing project and its contracts.

## Prerequisites

- Visual Studio 2022 with ASP.NET and web development workload.
- .NET Framework 4.8 developer pack.
- SQL Server, SQL Server Express, or SQL Server Developer Edition.
- A SQL login or Windows login with access to the `ServiceManagementSystem` database.

## Setup

1. Clone the repository.

2. Restore NuGet packages in Visual Studio:
   - Open `ServiceManagementSystem.sln`.
   - Right-click the solution.
   - Select `Restore NuGet Packages`.

3. Create the database:
   - Open `ServiceManagementSystemSchema.sql`.
   - Run it against your local SQL Server.

4. Create a local connection string file:
   - Copy `ServiceManagementSystem/ConnectionStrings.example.config`.
   - Rename the copy to `ServiceManagementSystem/ConnectionStrings.config`.
   - Replace `YOUR_SERVER`, `YOUR_USERNAME`, and `YOUR_PASSWORD`.

   Example SQL authentication server value:

   ```txt
   localhost,3435
   ```

   Example Windows authentication provider connection string:

   ```xml
   data source=localhost;initial catalog=ServiceManagementSystem;integrated security=True;MultipleActiveResultSets=True;App=EntityFramework
   ```

5. Run the app:
   - Set `ServiceManagementSystem` as the startup project.
   - Start with IIS Express.
   - Open `https://localhost:44321/Default.aspx`.

## Local Configuration

`Web.config` loads database settings from:

```txt
ServiceManagementSystem/ConnectionStrings.config
```

That file is ignored by Git because it contains local credentials. Commit only:

```txt
ServiceManagementSystem/ConnectionStrings.example.config
```

## Database Notes

The schema script creates the initial tables and foreign keys. If you add database changes later, place incremental SQL scripts under:

```txt
Database/Changes/
```

Use a date prefix, for example:

```txt
2026-05-25_add-site-project-indexes.sql
```

## Git Hygiene

Do not commit:

- `.vs/`
- `bin/`
- `obj/`
- `packages/`
- `*.user`
- `ServiceManagementSystem/ConnectionStrings.config`

If any of those were already committed, remove them from Git tracking while keeping the local files:

```bash
git rm -r --cached .vs packages ServiceManagementSystem/bin ServiceManagementSystem/obj ServiceManagementSystem/.vs
git rm --cached ServiceManagementSystem/ConnectionStrings.config ServiceManagementSystem/ServiceManagementSystem.csproj.user
```

Then commit the cleanup.
