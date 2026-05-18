# Quinfy Rails Pizza Challenge Solution

This repository contains a Ruby on Rails implementation of the pizza order overview challenge.

## Implemented Features

- Backend and server-rendered web UI with Rails.
- Lists open orders with item details.
- Calculates total order price including:
	- Pizza base price and size multiplier.
	- Extra ingredients multiplied by pizza size.
	- Omitted ingredients with no price change.
	- Promotion code support (free-pizza logic).
	- Optional invoice discount code (% based).
- `PATCH /orders/:id` endpoint to mark an order as completed.
- Completed orders are no longer shown in the listing.
- Seed import from [data/orders.json](data/orders.json).
- Pricing configuration loaded from [data/config.yml](data/config.yml).

## Tech Stack

- Ruby 3.3+
- Rails 7.2
- SQLite3
- Minitest + RuboCop

## Data Model

- `Order`
	- `id` (string, UUID from source JSON)
	- `state` (`OPEN`, `COMPLETED`)
	- `placed_at`
	- `promotion_codes` (JSON array)
	- `discount_code` (nullable)
- `OrderItem`
	- belongs to `Order`
	- `name`, `size`
	- `added_ingredients` (JSON array)
	- `removed_ingredients` (JSON array)

## Setup

1. Install dependencies:

```bash
bundle install
```

2. Prepare database and seed sample data:

```bash
bin/rails db:migrate db:seed
```

3. Start the app:

```bash
bin/rails server
```

4. Open:

```text
http://localhost:3000
```

## API Endpoint

- `PATCH /orders/:id`
	- Marks an order as completed.
	- Redirects back to `/orders`.

Example:

```bash
curl -X PATCH http://localhost:3000/orders/316c6832-e038-4599-bc32-2b0bf1b9f1c1
```

## Tests and Lint

Run tests:

```bash
bin/rails test
```

Run linting:

```bash
bin/rubocop
```

## Notes on Pricing Rules

- Promotion discounts apply to the pizza base component only, not extra ingredients.
- Discount codes are applied after promotion deductions.
- Prices are calculated in `OrderPriceCalculator` using configuration from `data/config.yml`.
