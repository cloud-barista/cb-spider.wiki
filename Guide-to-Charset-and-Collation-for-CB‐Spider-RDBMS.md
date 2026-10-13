# Guide to Charset and Collation for CB-Spider RDBMS

> **Language**: [English](#) | [한국어](Guide-to-Charset-and-Collation-for-CB‐Spider-RDBMS(KR))

## Overview
- When creating a database inside an RDBMS instance, CB-Spider lets you optionally specify `Charset`/`Collation` (`mysql`/`mariadb` engines only).
- How each CSP actually applies this — native API, direct SQL, or a stored procedure — and what preconditions apply differ significantly. In some cases a request can come back `"created"` while the CSP silently ignores the value you asked for. This guide explains how to specify Charset/Collation safely and avoid that trap.
- For the full verification results and underlying mechanics across 9 CSPs (MySQL) / 4 CSPs (MariaDB), see the [rdbms-mysql-test/charset-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/charset-test/README.md) and [collation-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/collation-test/README.md) — this guide is the practical, usage-oriented counterpart to those documents.

### Why this matters
- **Charset** defines what byte encoding is used to store the characters in a database. Get it wrong, and some characters (Korean, emoji, etc.) can be silently corrupted (replaced with `?`) or rejected outright on insert.
- **Collation** defines the rules for sorting (`ORDER BY`) and comparing (`=`, `LIKE`) strings within a given charset. A `_ci` (case-insensitive) collation treats `'ABC'` and `'abc'` as equal; a `_bin` (binary) collation treats them as different values.
- When migrating from an existing system or matching an on-premises database's sort order, you often need a specific Charset/Collation — not just whatever the CSP defaults to.

### CB-Spider's Approach: Values Are Not Validated Against a Fixed List
- CB-Spider does not validate `Charset`/`Collation` against a fixed enum. MySQL and MariaDB keep adding new charsets/collations across versions (e.g. MySQL 8.0's `utf8mb4_0900_ai_ci`, MariaDB 11.4.2+'s `utf8mb4_uca1400_ai_ci`), and CB-Spider has no reliable way to track all of them in advance.
- Instead, CB-Spider only checks that the value is **safe to use as a SQL identifier** (letters, digits, and underscores only). Once that check passes, the value is handed straight through to the CSP API or SQL engine — and if the engine doesn't recognize it, the engine's own error is returned as-is.
- In other words, a bogus value like `Charset=invalidvalue` fails with an error from the MySQL/MariaDB engine or the CSP API, not from CB-Spider itself.

---

## Database Creation API

```
POST /spider/rdbms/{Name}/databases
```

### Request Fields

| Field | Required | Description |
|------|:---:|------|
| `ConnectionName` | ✅ | Connection name |
| `DatabaseName` | ✅ | Name of the database to create |
| `MasterUserName` | Conditional | See [Per-CSP Support](#per-csp-support) below — required by some CSPs |
| `MasterUserPassword` | Conditional | Same as above |
| `Charset` | Optional | e.g. `utf8mb4`, `latin1` — valid for `mysql`/`mariadb` only |
| `Collation` | Optional | e.g. `utf8mb4_unicode_ci`, `utf8mb4_bin` — valid for `mysql`/`mariadb` only |

> Specifying `Charset`/`Collation` on a `postgres`-engine instance is rejected with an error.

### Example Call

```bash
curl -u admin:your-secure-password -sX POST \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "DatabaseName": "mydb",
    "MasterUserName": "myadmin",
    "MasterUserPassword": "Password123!",
    "Charset": "utf8mb4",
    "Collation": "utf8mb4_unicode_ci"
  }' | jq
```

**Success response**
```json
{ "message": "created" }
```

> ⚠️ A `"created"` response doesn't by itself guarantee `Charset`/`Collation` were actually applied as requested — see [Per-CSP Support](#per-csp-support) below for CSP-specific caveats. (Azure, in particular, was once found to silently drop a `Charset`-only request and fall back to the server default — CB-Spider now compensates for this automatically; see [CSP-Specific Notes](#csp-specific-notes).)

---

## Per-CSP Support

CB-Spider applies Charset/Collation through a different mechanism per CSP. Whether `MasterUserName`/`MasterUserPassword` is required also depends on the mechanism.

| CSP | Mechanism | MasterUserName/Password required? |
|:---:|---------|:---:|
| Azure, GCP, OpenStack, Alibaba | **CSP-native API** — the Create Database API itself accepts Charset/Collation fields | Not normally (except Azure when `Charset` is given without `Collation` — CB-Spider then looks up the real default collation, see [Azure](#azure)) |
| Tencent | **Native API (Charset) + SQL (Collation)** — Tencent's API has no Collation field at all | Only when `Collation` is given (triggers a follow-up `ALTER DATABASE ... COLLATE ...` over SQL right after creation) |
| NCP | **SQL stored procedure** — calls NCP's documented `sys.ncp_create_db('name','charset','collation')` | Whenever `Charset` or `Collation` is given |
| NHN | **SQL (`CREATE DATABASE ... CHARACTER SET ... COLLATE ...`)** | Whenever `Charset` or `Collation` is given — also requires enabling "Direct Control" beforehand in the NHN console (see [NHN](#nhn)) |
| AWS, IBM | **SQL (`CREATE DATABASE ... CHARACTER SET ... COLLATE ...`)** — no CSP-native database management API exists | Always required (regardless of Charset/Collation) |

> `MasterUserName`/`MasterUserPassword` must be the same credentials set at instance creation time — CB-Spider doesn't return them from any lookup API afterward, since it has no reliable way to re-confirm the actual master account across every CSP.

### Flow (when only Charset is given)

```mermaid
flowchart TD
    A["POST .../databases<br/>Charset=X, Collation=(empty)"] --> B{CSP mechanism}
    B -->|Azure| C1["Look up the real default collation,<br/>then one native API call"]
    B -->|GCP/OpenStack/Alibaba| C2["One native API call<br/>(Collation can stay empty)"]
    B -->|Tencent| C3["Native API applies Charset only<br/>(no SQL needed since Collation wasn't given)"]
    B -->|NCP| C4["SQL: CALL sys.ncp_create_db<br/>(name, X, '')"]
    B -->|NHN| C5["SQL: CREATE DATABASE ...<br/>CHARACTER SET X<br/>(requires Direct Control)"]
    B -->|AWS/IBM| C6["SQL: CREATE DATABASE ...<br/>CHARACTER SET X"]
```

---

## Limitations in Private Mode

- In the table above, any CSP that relies on **SQL (or a SQL-based stored procedure)** — Tencent's Collation step, NCP, NHN, and AWS/IBM — requires the CB-Spider server to connect **directly over TCP** to the target instance.
- If the instance is in Private Mode (`PublicAccess=false`, no public IP — reachable only on a private network) and the CB-Spider server has no routing path to that network:

  | CSP | Impact |
  |:---:|---|
  | AWS, IBM | Database creation itself fails entirely (regardless of whether Charset/Collation is requested — these two CSPs' whole creation path is SQL-only to begin with) |
  | Tencent | `Charset` alone still works; only adding `Collation` fails |
  | NCP, NHN | Fails whenever `Charset` or `Collation` is given — creating with defaults (neither specified) still works |
  | Azure | Fails only for a `Charset`-only request with `Collation` omitted (the automatic default-collation lookup needs SQL) — specifying both, or omitting both, is unaffected |
  | GCP, OpenStack, Alibaba | No impact — Charset/Collation are both handled through the CSP-native API |

- There is no CSP-native API alternative here: Tencent's API simply has no Collation field, NCP's own documented workaround is itself a SQL stored procedure, and NHN's native API doesn't accept charset/collation parameters at all.
- In all these cases, creating the database with default (engine-default) Charset/Collation still works — only the option to request a specific Charset/Collation is unavailable.
- For the full list of other Private Mode limitations (TLS status check, OpenStack master-user privileges, etc.), see "Features unavailable in Private Mode" in the [RDBMS Management Guide](RDBMS‐Management‐Guide).

---

## Examples

### Charset only (Collation left to the engine's default)

```bash
curl -u admin:your-secure-password -sX POST \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "DatabaseName": "mydb",
    "MasterUserName": "myadmin",
    "MasterUserPassword": "Password123!",
    "Charset": "utf8mb4"
  }' | jq
```

### Charset + Collation (precise control over sort/compare behavior)

```bash
curl -u admin:your-secure-password -sX POST \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "DatabaseName": "mydb",
    "MasterUserName": "myadmin",
    "MasterUserPassword": "Password123!",
    "Charset": "utf8mb4",
    "Collation": "utf8mb4_bin"
  }' | jq
```

> "Default-family" collations like `utf8mb4_general_ci`/`utf8mb4_0900_ai_ci`/`utf8mb4_uca1400_ai_ci` are named differently across MySQL/MariaDB versions. `utf8mb4_bin` (case-sensitive, byte-exact comparison), by contrast, is a stable name that exists under this exact spelling in every MySQL/MariaDB version.

### Failure case: specifying Collation on Alibaba MariaDB

```bash
curl -u admin:your-secure-password -sX POST \
  http://localhost:1024/spider/rdbms/cb-spider-mariadb-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "alibaba-beijing-config",
    "DatabaseName": "mydb",
    "MasterUserName": "myadmin",
    "MasterUserPassword": "Password123!",
    "Charset": "utf8mb4",
    "Collation": "utf8mb4_bin"
  }' | jq
```

**Response (a clear error — not silently ignored)**
```json
{ "message": "Alibaba CreateDatabase: Collation is not supported on MariaDB instances (Alibaba's API documents CollationName as MySQL-only, and a MariaDB instance silently ignores it rather than erroring) -- omit Collation and specify only Charset" }
```

---

## Quick Start

```bash
export SPIDER_URL=http://localhost:1024
export SPIDER_AUTH=admin:change-your-password

curl -u $SPIDER_AUTH -sX POST \
  "$SPIDER_URL/spider/rdbms/cb-spider-mysql-test/databases" \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "DatabaseName": "mydb",
    "MasterUserName": "myadmin",
    "MasterUserPassword": "Password123!",
    "Charset": "utf8mb4",
    "Collation": "utf8mb4_unicode_ci"
  }' | jq

# Verify the result by connecting directly with a SQL client
mysql -h <Endpoint host> -P 3306 -u myadmin -p -e \
  "SELECT DEFAULT_CHARACTER_SET_NAME, DEFAULT_COLLATION_NAME FROM information_schema.SCHEMATA WHERE SCHEMA_NAME='mydb';"
```

---

## Checking via AdminWeb

- An RDBMS instance's detail panel has a **+ Database** button that opens a "Create Database" dialog with optional **Charset**/**Collation** fields below Database Name.
- Both fields are valid for `mysql`/`mariadb` only, and a note in the dialog reminds you that not every CSP supports them. If you specify `Charset` without `Collation`, some CSPs (Azure) need the User/Password you've already entered to connect — no extra action is needed if you've already used Connect.

---

## CSP-Specific Notes

### Azure
- Azure MySQL Flexible Server's Database resource supports both `Charset` and `Collation`, but testing found that **specifying `Charset` alone and leaving `Collation` empty causes Azure to silently ignore it** and create the database with the server default charset (typically `utf8mb4`) instead.
- CB-Spider detects this and, for Azure specifically, when only `Charset` is given, it first **queries the target instance directly over SQL** (`information_schema.CHARACTER_SETS`) to find that charset's real default collation, then sends both values to Azure's API together. This is why Azure requires `MasterUserName`/`MasterUserPassword` even for a `Charset`-only request.
- Specifying both `Charset` and `Collation` yourself skips this lookup entirely.

### Tencent
- Tencent CDB's CreateDatabase API only has a `CharacterSetName` field — there's no Collation field at all.
- When `Collation` is given, CB-Spider runs a follow-up `ALTER DATABASE ... COLLATE ...` over SQL right after creating the database. If that ALTER fails, CB-Spider automatically rolls back (deletes) the database it just created, so it never leaves one behind with the wrong collation.

### NCP
- NCP Cloud DB for MySQL has no Charset/Collation fields in its native API, and its security policy doesn't grant the master account a plain `CREATE DATABASE` SQL privilege either.
- Instead, CB-Spider calls NCP's officially documented stored procedure, `CALL sys.ncp_create_db('dbname', 'charset', 'collation')`, directly over SQL — this path is used whenever either `Charset` or `Collation` is given.
- This SQL call requires the CB-Spider server to connect directly over TCP to the instance (see [Limitations in Private Mode](#limitations-in-private-mode) below). NCP has no API to assign a Public Domain, so a create request with `PublicAccess=true` is rejected outright — if the CB-Spider server has no routing path (e.g. same VPC), create the instance with `NCPAutoOpenACG=true` to open its ACG, then manually configure a Public Domain via the NCP Console. See [10.7](RDBMS‐Management‐Guide#107-ncp-ncpautoopenacg-option) of the RDBMS Management Guide for details.

### NHN
- NHN Cloud RDS blocks the master account's SQL `CREATE DATABASE` privilege by default. To specify `Charset`/`Collation`, you must first **enable "DB Schema & User Direct Control" ("Direct Control") in the NHN console**.
  - Path: Log in to the NHN console → Database → RDS for MySQL (or MariaDB) → switch the DB instance list to "Group" view → select the target group → Basic Info tab → **Edit** → enable "DB Schema & User Direct Control"
  - ⚠️ Enabling it immediately grants broad privileges (`CREATE`, `DROP`, `ALTER`, `CREATE USER`, etc.) on `*.*` to **every currently existing user**. It is also **irreversible** — turning it back off does not revoke privileges already granted. Apply this carefully in production.
  - With Direct Control disabled, specifying `Charset`/`Collation` surfaces the **MySQL/MariaDB engine's own permission-denied error** (`Error 1044: Access denied ...`) directly, not a CB-Spider "unsupported" message.
  - RDS for MySQL and RDS for MariaDB are separate DB instance groups, so Direct Control must be **enabled separately for each**.

### Alibaba
- Alibaba RDS's CreateDatabase API supports `CharacterSetName` for both MySQL and MariaDB, but its documentation states `CollationName` is **MySQL-instances-only**.
- Testing confirmed that on a **MariaDB** instance, specifying `Collation` is silently ignored (no error), and the database is created with the default collation (`utf8mb4_general_ci`) instead.
- Rather than letting this pass silently, CB-Spider **rejects the create request with a clear error when `Collation` is given for an Alibaba MariaDB instance**. For Alibaba MariaDB, specify only `Charset`.
- On Alibaba **MySQL** instances, both Charset and Collation are fully supported.

### GCP, OpenStack
- Both support Charset/Collation natively through their APIs, and a `Charset`-only request already gets the correct default collation applied (unlike Azure, no extra compensation logic is needed).
- OpenStack Trove's Database/User API is officially documented as supported for the `mysql` datastore only — behavior on a `mariadb` datastore can vary by deployment. CB-Spider's own test results (see the [RDBMS Management Guide](RDBMS‐Management‐Guide#55-database-charsetcollation-validation-based-on-testrdbms-mariadb-testcharset-test-collation-test)) reflect the specific deployment tested at the time, not a universal guarantee.

For the full verification results and rationale across 9 CSPs (MySQL) / 4 CSPs (MariaDB), see the Test Results sections of the [charset-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/charset-test/README.md) and [collation-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/collation-test/README.md).

---

## Security Notes

- `MasterUserName`/`MasterUserPassword` are passed in the request body, not as URL query parameters (List uses the `X-Master-User-Name`/`X-Master-User-Password` headers instead — see step 5 of the [RDBMS Management Guide](RDBMS‐Management‐Guide)'s operation flow). Only call this API over a trusted network path to the CB-Spider server.
- Enabling NHN's "Direct Control" **irreversibly grants broad privileges to every existing user** — review the security impact carefully before applying it to a production instance.
- The Tencent/NCP/NHN paths have CB-Spider connect directly to the target instance over SQL and execute DDL (`CREATE DATABASE`, `ALTER DATABASE`, a stored procedure call). If `MasterUserName`/`MasterUserPassword` leak, that privilege can be abused directly — protect these credentials with the same care as any regular application database account.

---
