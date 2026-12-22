---
name: dotnet
description: .NET / C# conventions. Use when working in a .NET project (.csproj, .sln, C#).
---

Existing project conventions win over these.

- Target the project's .NET version; new projects use the latest LTS.
- Layout: `src/<Project>`, `tests/<Project>.Tests`, one solution file.
- Minimal APIs for small services; controllers when endpoints and filters grow.
- Built-in DI, `IOptions<T>`, `ILogger<T>`. No MediatR, AutoMapper or repository-over-EF unless already used.
- EF Core: `DbContext` is the unit of work, scoped lifetime. Migrations via `dotnet ef`.
- Async all the way, pass `CancellationToken`. Never `.Result` or `.Wait()`.
- Nullable enabled. Records for DTOs.
- `HttpClient` via `IHttpClientFactory`. Use `DateTimeOffset`/UTC.
- Config: `appsettings.json` + env vars. Secrets via user-secrets or env, never committed.
- Tests: xUnit.
- Commands, only when asked: `dotnet build`, `dotnet test`, `dotnet format`.
