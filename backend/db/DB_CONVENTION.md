# Database migrations naming convention

Based on the "DevOps for databases" guidelines: **small batches**, meaning one script, one operation type and
one object. This keeps merge conflicts small and makes the history searchable from the file system
(`ls migrations/*Create_TB*`, `ls migrations/*_users.sql`).

```
V<YYYYMMDD>.<HHMM>__<Operation>_<ObjectType>_<ObjectName>.sql
```

| Part | Rule | Example |
|---|---|---|
| **1. Version** | Timestamp `YYYYMMDD.HHMM` in UTC, prefixed with `V`. It orders the scripts and avoids version clashes between branches. | `V20261201.2200` |
| Separator | Two underscores (Flyway requirement) | `__` |
| **2. Operation** | What the script does, in PascalCase. | `Create`, `Alter`, `Drop`, `Insert`, `Update`, `Delete` |
| **3. Object type** | Short code for the kind of object. | see the table below |
| **4. Object name** | The object the script changes, in `snake_case`, matching the real name. | `users`, `inspection_answers` |

Object types:

| Code | Object | Code | Object |
|---|---|---|---|
| `TB` | Table | `FN` | Function |
| `VW` | View | `PR` | Procedure |
| `IX` | Index | `TR` | Trigger |
| `FK` | Foreign key | `SQ` | Sequence |
| `CK` | Check or unique constraint | | |

`Insert`, `Update` and `Delete` scripts use the type of the object they change, so seeding a table is `Insert_TB_<table>`.

Examples:

```
V20261201.2200__Create_TB_users.sql
V20261202.0915__Alter_TB_sites.sql
V20261202.0930__Create_IX_inspections_status.sql
V20261203.1405__Insert_TB_templates.sql
V20261204.1100__Drop_VW_open_actions.sql
```

Rules:

1. One script, one operation, one object. If a change touches two tables, write two scripts, each with its own timestamp.
2. Never edit or rename a migration that has already been applied, and never reuse a timestamp. Add a new script instead.
3. Take the timestamp when you create the file, not when you open the PR. If a rebase leaves your script older than one already on `main`, rename it before it is applied anywhere.
4. Keep scripts forward-only. To undo a change, add a new script, for example `Drop_...` or `Alter_...`.
