# Car Wiper Blade Fitment Database (SQL & CSV Demo Sample)

A free sample of a structured **automotive windshield wiper blade fitment database** in **MySQL (`.sql`)** and **CSV (`.csv`)** formats, organized by **brand → model → modification**.

Each record includes **driver (left), passenger (right), and rear wiper blade lengths in millimetres (`mm`)**, plus the **wiper arm mount / connector type** (`mount_type`).

- **Full Database & Interactive Demo:** [Fitment API — Wiper Blade Fitment Database](https://fitment-api.com/en/wipers?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=top_cta)
- **REST API Docs (OpenAPI 3.0):** [api.fitment-api.com/docs](https://api.fitment-api.com/docs?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=api_docs)
- **Autonomous SQL / CSV Dumps:** [fitment-api.com/en/dumps](https://fitment-api.com/en/dumps?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=dumps_link)

---

## Sample Scope & Files Included

This demo slice contains **8 vehicle brands** (`Acura`, `Audi`, `Bentley`, `BMW`, `BYD`, `GAZ`, `Geely`, `Genesis`), **204 models**, and **433 vehicle modifications** (matching the public `fitment_demo_key` API scope).

Each table is provided in both **SQL** (`CREATE TABLE` + `INSERT`, InnoDB / `utf8mb4_unicode_ci` with indexes and foreign keys) and **CSV** (UTF-8 with header row):

| File | Format | Rows | Description |
| :--- | :---: | :---: | :--- |
| [`all_wipers.csv`](all_wipers.csv) | CSV | 433 | Denormalized flat table (`brand` + `model` + `modification` + specs) for quick preview in GitHub, Excel, or Python |
| [`all_wipers.sql`](all_wipers.sql) | SQL | 433 | Flat single-table SQL dump (`all_wipers`) |
| [`brands.csv`](brands.csv) / [`brands.sql`](brands.sql) | CSV / SQL | 8 | Normalized vehicle makes (`id`, `name`) |
| [`models.csv`](models.csv) / [`models.sql`](models.sql) | CSV / SQL | 204 | Normalized vehicle models linked via `brand_id` |
| [`modifications.csv`](modifications.csv) / [`modifications.sql`](modifications.sql) | CSV / SQL | 433 | Generations, body styles, years, wiper lengths (`mm`), and `mount_type` linked via `model_id` |

---

## Database Schema

### Relational Structure (`brands` → `models` → `modifications`)

```sql
brands (id, name)
  └── models (id, brand_id, name)
        └── modifications (id, model_id, name, mount_type, driver_length, passenger_length, rear_length)
```

### Column Reference (`all_wipers` / `modifications`)

| Column | Type | Description | Example |
| :--- | :--- | :--- | :--- |
| `brand` | `varchar(100)` | Vehicle manufacturer (make) | `Audi` |
| `model` | `varchar(200)` | Vehicle model | `A3 Sportback` |
| `modification` / `name` | `varchar(300)` | Generation, chassis code, and production years | `Audi A3 Sportback [8VA] 09.12-10.19` |
| `mount_type` | `varchar(100)` | Wiper arm connector / adapter type | `Push Button 16mm` |
| `driver_length` | `varchar(50)` | Driver-side (left) blade length in `mm` | `650` |
| `passenger_length` | `varchar(50)` | Passenger-side (right) blade length in `mm` | `450` |
| `rear_length` | `varchar(50)` | Rear window blade length in `mm` (`NULL` if no rear wiper) | `320` |

---

## Real Sample Preview (from `all_wipers.csv`)

| brand | model | modification | mount_type | driver_length | passenger_length | rear_length |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: |
| Acura | CDX | Acura CDX [RH4/5] 07.16-04.22 | Hook 9x3 | 650 | 450 | 250 |
| Acura | Integra | Acura Integra 01.22→ | Push Button 16mm | 600 | 475 | `NULL` |
| Audi | A1 | Audi A1 [GBA,GBH] Sportback 07.18-11.23 | Push Button 16mm | 650 | 450 | 280 |
| Audi | A3 | AUDI A3 [8P1] 12.04-03.13 | Pinch Tab | 600 | 480 | 337 |
| Audi | A3 Sportback | AUDI A3 Sportback [8YA] 11.19→ | AeroClip | 650 | 475 | `NULL` |
| Bentley | Arnage | Bentley Arnage II [RBS] 01.05-08.09 | Pin Lock | 600 | 600 | `NULL` |
| BMW | i3 | BMW i3 [I01] 11.13-11.23 | Side Pin 22mm | 750 | 530 | 290 |
| BYD | Atto 3 | BYD Atto 3 01.22→ | Push Button 19mm | 600 | 425 | 300 |
| Geely | Atlas | Geely Atlas II [FX11-J1] 01.23→ | Push Button 16mm | 600 | 400 | 350 |
| Genesis | G70 | Genesis G70 [IK] 04.18→ | Hook 9x3 | 650 | 450 | `NULL` |

---

## Quick Start: Import into MySQL

Import the normalized relational tables in parent-to-child order:

```bash
mysql -u root -p your_database < brands.sql
mysql -u root -p your_database < models.sql
mysql -u root -p your_database < modifications.sql
```

Or import the flat single-table view for fast exploration:

```bash
mysql -u root -p your_database < all_wipers.sql
```

Example query:

```sql
SELECT b.name AS brand, m.name AS model, mod.name AS modification,
       mod.mount_type, mod.driver_length, mod.passenger_length, mod.rear_length
FROM modifications AS `mod`
JOIN models m ON m.id = `mod`.model_id
JOIN brands b ON b.id = m.brand_id
WHERE b.name = 'Audi' AND m.name = 'A3';
```

---

## Test the Live REST API (No Registration Required)

You can also query the Wipers REST API directly using the public demo key `fitment_demo_key` (up to 100 requests/hour, same demo brands + visual reference photos for **32 wiper arm mount types**):

```bash
# List brands
curl -H "Authorization: Bearer fitment_demo_key" \
  "https://api.fitment-api.com/v1/wipers/brands"

# List all 32 wiper mount types with connector illustrations
curl -H "Authorization: Bearer fitment_demo_key" \
  "https://api.fitment-api.com/v1/wipers/mounts"
```

**[Try the Interactive Wiper Finder Demo →](https://fitment-api.com/en/wipers?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=live_demo)**

---

## Get the Full Wiper Blade Database

The full production database covers passenger cars, crossovers, SUVs, and light commercial vehicles across **European, North American (USDM), Asian, and Chinese markets** (updated through 2026), including **32 mount type illustrations**.

Available in two formats:
1. **One-time SQL / CSV Dump** — local MySQL / PostgreSQL deployment with direct JOINs to your product catalog and zero rate limits.
2. **Cloud REST API (`/v1/wipers/...`)** — fast JSON API with automatic catalog updates and CDN-hosted connector images.

**[Get Full Wiper Blade Database or API Access →](https://fitment-api.com/en/wipers?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=full_database)**

---

## Other Automotive Fitment Databases by Fitment API

- [Tires & Wheels Fitment Database (PCD, ET, DIA, Tire Sizes)](https://fitment-api.com/en/tyres?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=cross_tyres)
- [Motorcycle Tires Fitment Database](https://fitment-api.com/en/moto-tires?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=cross_moto_tires)
- [Car, Moto & Truck Batteries Database (Ah, CCA, Polarity, Dimensions)](https://fitment-api.com/en/batteries?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=cross_batteries)
- [Automotive Bulbs / Lamps Database (ECE Sockets, Halogen / LED / Xenon)](https://fitment-api.com/en/lamps?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=cross_lamps)

---

## License

This demo sample is provided for evaluation and testing purposes only. For commercial licensing of the full database or REST API, visit [fitment-api.com](https://fitment-api.com/en/wipers?utm_source=github&utm_medium=readme&utm_campaign=wipers_demo_sample&utm_content=footer_license).
