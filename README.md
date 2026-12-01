# Employee Management Application

A full-stack employee management app with a **Laravel REST API** backend and a **Flutter** mobile frontend. Employees who are **active** and have completed **more than 5 years** of service are highlighted in green.

## Screenshots

<p align="center">
  <img src="screenshots/1.png" width="250" />
  <img src="screenshots/2.png" width="250" />
  <img src="screenshots/3.png" width="250" />
</p>

## Tech Stack

| Layer    | Technology              |
|----------|-------------------------|
| Backend  | PHP 8.4 / Laravel 13    |
| Database | SQLite (dev) / PostgreSQL (prod) |
| Frontend | Flutter 3.7+ / Dart     |
| State Management | flutter_bloc     |
| HTTP Client | Dio                 |

## Project Structure

```
├── backend/            # Laravel REST API
│   ├── app/
│   ├── routes/api.php  # GET /api/employees
│   └── database/       # Migrations & seeders
├── mobile_frontend/    # Flutter app
│   └── lib/
│       ├── models/     # Employee, PaginatedEmployees
│       ├── services/   # API service (Dio)
│       └── screens/    # Employee list screen
├── screenshots/        # App screenshots
└── spec.md             # Full specification
```

## API

### `GET /api/employees`

| Param    | Type | Default | Description              |
|----------|------|---------|--------------------------|
| `limit`  | int  | 20      | Items per page (1-100)   |
| `offset` | int  | 0       | Items to skip            |

Response includes `data` (employee list) and `meta` (total, limit, offset, has_more).

## Live Demo

- **API**: https://zylu-production.up.railway.app/api/employees
- **APK Download**: [Google Drive](https://drive.google.com/file/d/1wsYufM2_O7Z7PbWvOeZEb5cjglfaXg1J/view?usp=sharing)

## Getting Started

### Prerequisites

- PHP 8.4+
- Composer
- Flutter SDK 3.7+

### Backend

```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
touch database/database.sqlite
php artisan migrate --seed
php artisan serve
```

The API will be available at `http://localhost:8000/api/employees`.

### Mobile Frontend

```bash
cd mobile_frontend
flutter pub get
flutter run
```

The API base URL is configured in `lib/src/core/api_service.dart`.

### Running Tests

**Backend:**
```bash
cd backend
php artisan test
```

**Frontend:**
```bash
cd mobile_frontend
flutter test
```

## Business Rules

- **Highlight rule**: An employee is highlighted (green) when `is_active == true` AND they have completed **more than 5 years** of service (5-year anniversary must be strictly in the past).
- `years_of_service` and `is_highlighted` are computed on the backend only.
- Results are ordered by name (ascending), with `id` as a tie-breaker.

## Deployment

The backend is configured for deployment on [Railway](https://railway.app) with a Dockerfile. Set the root directory to `backend` and provision a PostgreSQL database.
