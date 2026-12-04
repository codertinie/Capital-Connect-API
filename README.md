# Capital Connect API

Backend service for **Capital Connect**, an aviation flight-training portal. The API provides account registration and authentication, user profiles, flight bookings, and flight schedules for student, instructor, and administrator accounts.

- **Repository:** [Capital-Connect-API](https://github.com/codertinie/Capital-Connect-API)
- **Production API:** https://capital-connect-api.onrender.com
- **Frontend repository:** [Capital-Connect-Client](https://github.com/codertinie/Capital-Connect-Client)

> **Project status:** This is a portfolio/demo application. Review the security notes before using it with real users or operational flight-training data.

## Technology stack

- Ruby 3.3.14
- Ruby on Rails 6.1.7 (API-only application)
- PostgreSQL
- Puma
- BCrypt password hashing via `has_secure_password`
- JSON Web Tokens (JWT) for API authentication
- Active Model Serializers
- Rack CORS

## Core functionality

- Register and authenticate users.
- Support three account roles: `Student`, `Instructor`, and `Admin`.
- Manage user profile information.
- Create and view flight bookings.
- Create, view, and update flight schedules.
- Return related student and instructor information with booking and schedule records.
- Optionally seed a small set of demo users, bookings, and schedules.

## Architecture

The Rails application runs in API-only mode and exposes JSON endpoints.

- **Models:** `User`, `Booking`, and `FlightsSchedule`.
- **Controllers:** `AuthController`, `UsersController`, `StudentsController`, `InstructorsController`, `AdminsController`, `BookingsController`, and `FlightsSchedulesController`.
- **Authentication:** `ApplicationController` validates a Bearer JWT for protected controller actions.
- **Serialization:** `UserSerializer` controls the user attributes returned by authentication and user responses.

The `type` database column represents the account role. The User model disables Rails Single Table Inheritance for this column and validates it against the supported roles.

## Getting started

### Prerequisites

Install:

- Ruby **3.3.14** (see `.ruby-version`)
- Bundler
- PostgreSQL
- Git

### 1. Clone the repository

```bash
git clone https://github.com/codertinie/Capital-Connect-API.git
cd Capital-Connect-API
```

### 2. Install dependencies

```bash
bundle install
```

### 3. Configure PostgreSQL

The development database is configured in `config/database.yml` as `Capital_Connect_API_development`. Make sure PostgreSQL is running and your local PostgreSQL user can create databases.

Create and migrate the database:

```bash
bundle exec rails db:create
bundle exec rails db:migrate
```

### 4. Start the API

```bash
bundle exec rails server -p 3001
```

The local API will be available at:

```text
http://localhost:3001
```

The frontend currently points to the deployed API host in `src/api.js`. For local end-to-end development, change `API_BASE_URL` in the client to `http://localhost:3001` and restore the production URL before deploying the client.

## Configuration

### Database

In production, provide a PostgreSQL connection string through:

- `DATABASE_URL`

Rails uses the URL configured in `config/database.yml` for the production database.

### Rails secrets

Configure production secrets in the hosting provider's environment settings. At minimum, provide a secure `SECRET_KEY_BASE`. If the deployment uses encrypted Rails credentials, configure `RAILS_MASTER_KEY` as well.

**Important:** The current JWT implementation in `app/controllers/application_controller.rb` still uses a hardcoded signing secret. Move JWT signing and verification to a private environment variable and rotate the signing key before production use. Do not place secrets in source control or documentation.

### Optional demo data

Demo data is disabled by default. To enable it in a controlled environment, set:

- `SEED_DEMO_DATA=true`
- `DEMO_ACCOUNT_PASSWORD` to a private password of at least 12 characters

Then run:

```bash
bundle exec rails db:seed
```

The seed script creates or updates:

- 2 demo Student accounts
- 2 demo Instructor accounts
- 4 sample flight schedules
- 2 sample bookings

The demo account email addresses are:

- `demo.student@capitalconnect.test`
- `demo.student2@capitalconnect.test`
- `demo.instructor@capitalconnect.test`
- `demo.instructor2@capitalconnect.test`

The password is the value you configured in `DEMO_ACCOUNT_PASSWORD`. The seed script does **not** create an Admin account.

## Authentication

Except for explicitly public actions, requests must include the JWT returned by the login endpoint.

```http
Authorization: Bearer YOUR_JWT
```

### Register

`POST /users`

Example request:

```json
{
  "user": {
    "username": "sample_student",
    "email": "student@example.com",
    "password": "use-a-strong-password",
    "password_confirmation": "use-a-strong-password",
    "type": "Student"
  }
}
```

Accepted role values in the model are `Student`, `Instructor`, and `Admin`. The public frontend signup form is intended for Student and Instructor registration.

A successful registration returns the serialized user and token fields (`token` and `jwt`).

### Login

`POST /login`

```json
{
  "user": {
    "email": "student@example.com",
    "password": "your-password"
  }
}
```

A successful login returns:

- `user`: serialized account details, including its role
- `jwt`: the Bearer token to use on protected requests

Invalid credentials return HTTP `401`.

## API endpoints

All paths are relative to `https://capital-connect-api.onrender.com` in production. The API accepts and returns JSON.

| Method | Endpoint | Purpose | Authentication |
| --- | --- | --- | --- |
| POST | `/users` | Register an account | Public |
| POST | `/login` | Authenticate and receive a JWT | Public |
| GET | `/users` | List users | Required |
| GET | `/users/:id` | Retrieve a user | Required |
| PATCH / PUT | `/users/:id` | Update permitted user profile fields | Required |
| PATCH | `/update_password` | Change the current user's password | Required |
| GET | `/students` | List student accounts | Required |
| GET | `/students/:id` | Retrieve a student | Required |
| PATCH / PUT | `/students/:id` | Update student profile fields | Required |
| GET | `/instructors` | List instructor accounts | Public |
| GET | `/instructors/:id` | Retrieve an instructor | Required |
| PATCH / PUT | `/instructors/:id` | Update instructor profile fields | Required |
| GET | `/admins` | List administrator accounts | Required |
| GET | `/admins/:id` | Retrieve an administrator | Required |
| PATCH / PUT | `/admins/:id` | Update administrator profile fields | Required |
| GET | `/bookings` | List bookings | Required |
| POST | `/bookings` | Create a booking | Required |
| GET | `/bookings/:id` | Retrieve a booking | Required |
| GET | `/flights_schedules` | List flight schedules | Required |
| POST | `/flights_schedules` | Create a flight schedule | Required |
| GET | `/flights_schedules/:id` | Retrieve a flight schedule | Required |
| PATCH / PUT | `/flights_schedules/:id` | Update a flight schedule | Required |

### Booking payload

The booking controller accepts either a flat JSON body or a Rails-style `booking` object. Supported fields include `student_id`, `instructor_id`, `date`, `aircraft`, `destination`, `destinationtype`, and `duration`.

### Flight schedule payload

The schedule controller accepts either a flat JSON body or a Rails-style `flight_schedule` object. Supported fields include `student_id`, `instructor_id`, `aircraft`, `date`, `time`, `start_time`, `stop_time`, `destination`, and `duration`.

## Error responses

The API uses standard HTTP status codes. Common examples:

- `201 Created`: a resource was created.
- `202 Accepted`: login succeeded.
- `401 Unauthorized`: invalid credentials or missing/invalid authentication.
- `404 Not Found`: the requested record does not exist.
- `422 Unprocessable Entity`: validation failed.

Validation errors generally return a JSON object containing a `message` or `error` description.

## Running checks

The GitHub Actions workflow at `.github/workflows/ci.yml` starts PostgreSQL, installs the Ruby dependencies, loads the database schema, and verifies that Rails boots.

Run the same basic checks locally:

```bash
bundle exec rails db:schema:load
bundle exec rails runner 'puts "Capital Connect API booted"'
```

The current CI workflow is a boot/schema smoke check; it should not be interpreted as comprehensive automated endpoint or authorization test coverage.

## Deployment (Render)

The API is deployed at:

https://capital-connect-api.onrender.com

The repository includes `bin/render-build.sh`, which:

1. Installs Ruby dependencies.
2. Runs database migrations.
3. Runs the demo seed only when `SEED_DEMO_DATA=true`.

Configure the Render service with:

- **Build command:** `./bin/render-build.sh`
- **Start command:** `bundle exec puma -C config/puma.rb`
- **Environment:** production
- **Database:** a PostgreSQL database connected through `DATABASE_URL`
- **Secrets:** `SECRET_KEY_BASE` and, when required by encrypted credentials, `RAILS_MASTER_KEY`

Do not enable demo seeding on a production database unless the demo records are intentionally required.

## Security and production-readiness notes

This repository is currently a demonstration project and needs a security hardening pass before handling real accounts or flight operations.

1. **Public role assignment:** `POST /users` is public and currently permits the `type` attribute, including `Admin`. This means an unauthenticated caller can attempt to register an Admin account. Public signup must not be allowed to grant administrator privileges.
2. **JWT secret management:** JWT signing currently uses a hardcoded secret. Move it to a private environment variable and rotate the key.
3. **Authorization policy:** The global JWT check authenticates requests, but authentication is not the same as role-based authorization. Review every controller action for role and record-ownership checks, especially updates and administrative resources.
4. **CORS:** The current CORS configuration allows all origins. Restrict it to the deployed frontend origin(s).
5. **Frontend credentials:** Third-party weather service credentials are currently present in frontend source. Rotate exposed credentials and proxy secret-dependent requests through a backend service or use provider-approved public/restricted keys.

Do not use the current demo configuration as-is for a real aviation training operation.

## Related project

The React frontend is maintained separately:

[Capital Connect Client](https://github.com/codertinie/Capital-Connect-Client)
