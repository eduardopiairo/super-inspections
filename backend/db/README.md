# Database migrations

Schema changes are managed with [Flyway](https://documentation.red-gate.com/flyway). Migrations live in
[`migrations/`](migrations/) and the configuration is in [`flyway.toml`](flyway.toml). Run all Flyway
commands from this directory (`backend/db`).

## Prerequisites

- Docker
- Flyway CLI (`brew install flyway` on macOS)

## 1. Start a local Postgres

```bash
docker run --name super-inspections-db \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=super_inspections \
  -p 5432:5432 \
  -d postgres:16
```

These values match the `local` environment in `flyway.toml`. They are throwaway credentials for local use only.

Useful container commands:

```bash
docker ps                              # check it is running
docker logs super-inspections-db       # view logs
docker stop super-inspections-db       # stop (data is kept)
docker start super-inspections-db      # start again
docker rm -f super-inspections-db      # delete the container and its data
```

## 2. Run Flyway against the local database

```bash
cd backend/db

flyway -environment=local info       # show migration status
flyway -environment=local migrate    # apply pending migrations
flyway -environment=local validate   # check applied migrations match the files
flyway -environment=local clean -cleanDisabled=false   # DESTRUCTIVE: drops everything in the local DB
```

On a fresh database, `migrate` applies every script in `migrations/`. `baselineOnMigrate` and `baselineVersion = "1"`
only matter for a database that already has tables, like the existing Neon one.

## 3. Point the backend at the local database

In `backend/.env`:

```
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/super_inspections
```

Then run the API as described in [`../README.md`](../README.md).

## Adding a migration

1. Create `migrations/V<YYYYMMDD>.<HHMM>__<Operation>_<ObjectType>_<ObjectName>.sql`, following the
   [naming convention](NAMING_CONVENTION.md): one script, one operation, one object.
2. Run `flyway -environment=local migrate`, then `info` to confirm it applied.

## Neon (remote)

Use the **direct** (non-pooled) connection string. Pass credentials through the environment and never commit them:

```bash
export NEON_URL="jdbc:postgresql://<direct-host>/<db>?sslmode=require"
export NEON_USER=...
export NEON_PASSWORD=...

flyway -environment=neon info
flyway -environment=neon migrate
```

Always run `info` first and check what will be applied before running `migrate` against Neon.
