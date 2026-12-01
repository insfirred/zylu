# Employee Management Application — Specification

> This document is the single source of truth for the application.
> All code (backend and frontend) is generated and reviewed against this spec.

---

## 1. Overview

A simple Employee Management application that displays all employees using
**offset-based pagination**. Employees who are **active** and have completed
**more than 5 years** with the organization are highlighted in **green**.

| Layer    | Technology                  |
|----------|-----------------------------|
| Backend  | PHP / Laravel (REST API)    |
| Database | SQLite (default; MySQL supported via `.env`) |
| Frontend | Flutter (Android, iOS, Web, Desktop) |

---

## 2. Scope

### In scope
- Store employees in a database
- Expose a REST API to list employees with **offset-based pagination**
- Compute the highlight rule on the backend
- Flutter app that lists all employees, loading further pages on scroll
  (infinite scroll), and highlights qualifying ones in green
- Seed data covering every business-rule edge case and spanning multiple pages
- Automated tests for the business rule, pagination and API

### Out of scope
- Authentication / authorization
- Create, update, delete employees from the UI
- Cursor-based pagination
- Search, filtering, custom sorting
- Deployment to production

---

## 3. Data Model

### Table: `employees`

| Column        | Type      | Constraints                 | Description                    |
|---------------|-----------|-----------------------------|--------------------------------|
| `id`          | bigint    | PK, auto-increment          | Unique identifier              |
| `name`        | string    | required, indexed           | Full name                      |
| `email`       | string    | required, unique            | Work email                     |
| `designation` | string    | nullable                    | Job title                      |
| `join_date`   | date      | required                    | Date the employee joined       |
| `is_active`   | boolean   | required, default `true`    | Whether currently employed     |
| `created_at`  | timestamp |                             | Laravel timestamp              |
| `updated_at`  | timestamp |                             | Laravel timestamp              |

`name` is indexed because it is the primary sort key for pagination.

---

## 4. Business Rules

### BR-1: Years of service
`years_of_service` = number of **completed** full years between `join_date` and today.

### BR-2: Highlight rule
An employee is highlighted when **both** conditions are true:

```
is_highlighted = is_active == true
                 AND (join_date + 5 years) < today
```

"More than 5 years" means the 5-year anniversary must be **strictly in the past**.

### BR-3: Single source of truth
`years_of_service` and `is_highlighted` are computed **only on the backend**
and returned by the API. The frontend must not re-implement the rule; it only
renders the values it receives.

### BR-4: Deterministic ordering
Results are ordered by `name` ascending, then `id` ascending as a tie-breaker.
The tie-breaker guarantees that employees with the same name never appear on
two pages or get skipped between pages.

### Edge cases

| # | Scenario                                  | `is_active` | Service           | Highlighted |
|---|-------------------------------------------|-------------|-------------------|-------------|
| 1 | Long-tenured active employee              | true        | 8 years           | ✅ Yes      |
| 2 | Long-tenured inactive employee            | false       | 8 years           | ❌ No       |
| 3 | Anniversary is exactly today              | true        | exactly 5 years   | ❌ No       |
| 4 | One day past the 5-year anniversary       | true        | 5 years + 1 day   | ✅ Yes      |
| 5 | One day before the 5-year anniversary     | true        | 5 years − 1 day   | ❌ No       |
| 6 | Recent joiner                             | true        | 1 year            | ❌ No       |
| 7 | Recent joiner, inactive                   | false       | 1 year            | ❌ No       |

---

## 5. API Specification

**Base URL (local):** `http://127.0.0.1:8000/api`

### `GET /api/employees`

Returns a page of employees using offset-based pagination, ordered per BR-4.

**Query parameters**

| Param    | Type | Default | Rules                     | Description                       |
|----------|------|---------|---------------------------|-----------------------------------|
| `limit`  | int  | `20`    | integer, min 1, max 100   | Number of employees to return     |
| `offset` | int  | `0`     | integer, min 0            | Number of employees to skip       |

**Example requests**
```
GET /api/employees                     → first 20 employees
GET /api/employees?limit=10&offset=0   → employees 1–10
GET /api/employees?limit=10&offset=10  → employees 11–20
```

**Response `200 OK`**
```json
{
  "data": [
    {
      "id": 1,
      "name": "Ananya Sharma",
      "email": "ananya.sharma@example.com",
      "designation": "Senior Engineer",
      "join_date": "2018-03-15",
      "is_active": true,
      "years_of_service": 8,
      "is_highlighted": true
    }
  ],
  "meta": {
    "total": 57,
    "limit": 20,
    "offset": 0,
    "has_more": true
  }
}
```

**Employee fields**

| Field              | Type    | Notes                          |
|--------------------|---------|--------------------------------|
| `id`               | int     |                                |
| `name`             | string  |                                |
| `email`            | string  |                                |
| `designation`      | string \| null |                         |
| `join_date`        | string  | Format `YYYY-MM-DD`            |
| `is_active`        | boolean |                                |
| `years_of_service` | int     | Computed (BR-1)                |
| `is_highlighted`   | boolean | Computed (BR-2)                |

**Meta fields**

| Field      | Type    | Description                                         |
|------------|---------|-----------------------------------------------------|
| `total`    | int     | Total number of employees in the database           |
| `limit`    | int     | Limit applied to this request                       |
| `offset`   | int     | Offset applied to this request                      |
| `has_more` | boolean | `true` if `offset + count(data) < total`            |

**Pagination behaviour**
- `offset` ≥ `total` → `200` with `data: []` and `has_more: false`.
- Last page may contain fewer than `limit` items.

**Errors**

| Status | When                                                      | Body |
|--------|-----------------------------------------------------------|------|
| `422`  | `limit` or `offset` is non-integer, negative, `limit` = 0, or `limit` > 100 | Laravel validation format: `{ "message": "...", "errors": { "limit": ["..."] } }` |
| `500`  | Server/database error                                     | `{ "message": "..." }` |

**CORS:** `api/*` routes must allow cross-origin requests so the Flutter web build can call the API.

---

## 6. Frontend Specification (Flutter)

### Screen: Employee List
- Fetches the first page (`limit=20&offset=0`) on launch.
- Shows a header/legend: **"Green = active employees with more than 5 years of service"**.
- Shows a count: **"Showing X of Y employees"** using loaded items and `meta.total`.
- Each employee item shows:
  - Name
  - Designation
  - Join date
  - Years of service
  - Status badge: **Active** / **Inactive**
- If `is_highlighted == true`, the item's background is **green**
  (e.g. `Colors.green.shade100`) with sufficient text contrast.
- Non-highlighted items use the default card background.

### Pagination (infinite scroll)
- Page size: **20**.
- When the user scrolls within ~200px of the bottom and `has_more == true`,
  request the next page with `offset = number of items already loaded`.
- New items are **appended** to the existing list.
- Only one page request may be in flight at a time (no duplicate requests
  while scrolling fast).
- When `has_more == false`, stop requesting and show **"No more employees"**
  at the end of the list.

### States
| State                 | Behaviour                                                       |
|-----------------------|-----------------------------------------------------------------|
| Initial loading       | Centered progress indicator                                     |
| Success               | Scrollable list of loaded employees                             |
| Loading more          | Small progress indicator at the bottom of the list              |
| Empty                 | Message: "No employees found" (when `meta.total == 0`)          |
| Initial error         | Full-screen error message + **Retry** button                    |
| Load-more error       | Already-loaded items stay visible; inline error + **Retry** at the bottom, retrying the same offset |
| End of list           | "No more employees" footer                                      |
| Refresh               | Pull-to-refresh clears the list and reloads from `offset=0`     |

### Configuration
- API base URL is configurable at build/run time via
  `--dart-define=API_BASE_URL=...`.
- Default: `http://10.0.2.2:8000` (Android emulator → host machine).

### Structure
```
lib/
├── main.dart
├── config.dart
├── models/
│   ├── employee.dart
│   └── paginated_employees.dart     # data + meta
├── services/employee_api.dart       # fetchEmployees({limit, offset})
└── screens/employee_list_screen.dart
```

---

## 7. Seed Data

The database seeder must:
- Create at least one employee for **every edge case in Section 4**, with join
  dates calculated relative to the current date (so the seed data stays
  correct as time passes).
- Create additional employees via a factory so the total is **at least 50**,
  ensuring the Flutter app loads at least 3 pages at the default page size.
- Include at least two employees with the **same name** to exercise the BR-4
  tie-breaker.

---

## 8. Testing Requirements

### Backend (PHPUnit / Laravel feature tests)
- Freeze time with `Carbon::setTestNow()` for deterministic results.
- **Business rules**
  - One test per edge case in Section 4 asserting `is_highlighted`.
  - Test that `years_of_service` is correct.
- **Pagination**
  - No params → `limit` 20, `offset` 0, correct `meta`.
  - Custom `limit` and `offset` return the correct slice.
  - Consecutive pages contain no duplicates and no gaps (including same-name employees).
  - Last page returns remaining items and `has_more: false`.
  - `offset` ≥ `total` returns empty `data` and `has_more: false`.
  - Invalid params (`limit=0`, `limit=101`, `offset=-1`, `limit=abc`) return `422`.
- **Contract**: response contains exactly the `data` and `meta` fields in Section 5.

### Frontend (Flutter tests)
- `Employee.fromJson` and `PaginatedEmployees.fromJson` parse all fields correctly.
- Widget test: a highlighted employee renders with a green background;
  a non-highlighted one does not.
- Widget test (mocked API): scrolling to the bottom loads and appends the next
  page; no further request is made when `has_more == false`.

---

## 9. Acceptance Criteria

- [ ] `php artisan migrate --seed` creates at least 50 employees
- [ ] `GET /api/employees` returns data matching the contract in Section 5
- [ ] `limit` / `offset` work as specified, and invalid values return `422`
- [ ] All backend tests pass (`php artisan test`)
- [ ] Flutter app loads the first page, then further pages on scroll
- [ ] No duplicate or missing employees across pages
- [ ] Exactly the employees with `is_highlighted == true` appear green
- [ ] Loading, loading-more, empty, error, load-more error and end-of-list states work
- [ ] Pull-to-refresh reloads from the first page
- [ ] All Flutter tests pass (`flutter test`)
- [ ] README instructions run the app from a fresh clone

---

## 10. AI Development Guidelines

- AI coding agents implement this spec incrementally: backend first, then frontend.
- The agent must not add features outside the scope in Section 2.
- Every generated change is reviewed by the developer before committing.
- Any deviation from this spec requires updating this document first.