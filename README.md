# si-demo-harbor-image-push

Minimal public Spring Boot REST API used to learn this flow:

```text
Push to main -> GitHub Actions -> Maven test -> Docker build -> Harbor push -> smoke test
```

## API

```http
GET /api/hello
```

Example response:

```json
{
  "message": "Hello from si-demo-harbor-image-push!",
  "version": "local",
  "timestamp": "2026-07-25T12:00:00Z"
}
```

There is no authentication, database, or business layer.

## Local quick start (PowerShell)

```powershell
Set-ExecutionPolicy -Scope Process Bypass
./scripts/00-check-prerequisites.ps1
./scripts/01-run-tests.ps1
./scripts/02-build-image.ps1
./scripts/03-run-container.ps1
./scripts/04-test-api.ps1
```

Stop the container:

```powershell
./scripts/05-stop-container.ps1
```

## GitHub Actions configuration

Create a Harbor project first, then configure this GitHub repository:

Repository variable:

```text
HARBOR_PROJECT=<your Harbor project name>
```

Repository secrets:

```text
HARBOR_USERNAME=<Harbor user or robot-account username>
HARBOR_PASSWORD=<Harbor password or robot-account secret>
```

Every successful push to `main` publishes:

```text
demo.goharbor.io/<project>/si-demo-harbor-image-push:main
demo.goharbor.io/<project>/si-demo-harbor-image-push:sha-<full-commit-sha>
```

Pull requests run Maven verification but do not receive Harbor credentials and do not push an image.

## Important demo registry warning

`demo.goharbor.io` is for experiments only. It is not production-grade, is reset regularly, and should never contain sensitive images.
