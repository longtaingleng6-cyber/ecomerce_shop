# E-commerce Product API

A REST API built with Dart Frog for managing products, users, orders, and
payments.

## Request flow

```text
HTTP request
    -> Dart Frog route in routes/
    -> resource controller in lib/controllers/
    -> resource service in lib/services/
    -> AppDatabase in lib/database/database.dart
    -> model JSON response
```

- **Routes** match the URL and HTTP method, then delegate to a controller.
- **Controllers** parse request JSON, call the service, and return HTTP status
  codes and JSON responses.
- **Services** implement create, read, update, and delete operations.
- **Models** define the data shapes and JSON serialization.
- **AppDatabase** is a singleton in-memory store seeded with example records.

The current database is in memory. Changes made through the API are lost when
the server stops or restarts. Although PostgreSQL is listed as a dependency,
the current services do not use it.

## Requirements

- Dart SDK 3.8 or later
- Dart Frog CLI

If the `dart_frog` command is not available, install the CLI:

```powershell
dart pub global activate dart_frog_cli
```

## Run on Windows

Run these commands from the API project directory (not the parent
`ecommerce_shop` directory):

```
powershell
cd D:\ecommerce_shop\product_api
dart pub get
dart_frog dev --port 8099

```

Keep that terminal open while using the API. The development server watches
the project and reloads changes. Open [http://localhost:8099](http://localhost:8099)
to see the API welcome response.

If port 8099 is already in use, stop the other server using that port or choose
another free port, for example `dart_frog dev --port 8100`.

## API endpoints

| Method | Path | Description |
| --- | --- | --- |
| GET | `/` | API welcome message and route list |
| GET | `/products` | List products |
| POST | `/products` | Create a product |
| GET | `/products/:id` | Get a product |
| PUT | `/products/:id` | Replace/update a product |
| DELETE | `/products/:id` | Delete a product |
| GET | `/users` | List users |
| POST | `/users` | Create a user |
| GET | `/users/:id` | Get a user |
| PUT | `/users/:id` | Replace/update a user |
| DELETE | `/users/:id` | Delete a user |
| GET | `/orders` | List orders |
| POST | `/orders` | Create an order |
| GET | `/orders/:id` | Get an order |
| PUT | `/orders/:id` | Replace/update an order |
| DELETE | `/orders/:id` | Delete an order |
| GET | `/payments` | List payments |
| POST | `/payments` | Create a payment |
| GET | `/payments/:id` | Get a payment |
| PUT | `/payments/:id` | Replace/update a payment |
| DELETE | `/payments/:id` | Delete a payment |
| POST | `/auth/register` | Register an account |
| POST | `/auth/login` | Log in to an account |
| GET | `/swagger_spc` | OpenAPI specification as JSON |

For example, use `http://localhost:8099/products` to list products. Create and
update endpoints expect a JSON object matching that resource's model.

Register with `name`, `email`, and `password`; `phone` and `address` are
optional. Log in with `email` and `password`. Both endpoints return a `data`
object containing a bearer token and the user profile.

## Check the project

Run these from `D:\ecommerce_shop\product_api`:

```powershell
dart analyze
dart test
```

## Project layout

```text
lib/
  controllers/   HTTP request handling
  database/      In-memory data store and demo records
  models/        Product, user, order, and payment data models
  services/      Resource CRUD operations
routes/          Dart Frog URL and method routing
test/            Automated tests
```
