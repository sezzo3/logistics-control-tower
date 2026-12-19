# Logistics Control Tower

**Fleet tracking, dispatch, invoicing and reporting platform by [Sezgin Baktiaya](https://github.com/sezzo3), London.**

Live web version: https://sezzo3.github.io/logistics-control-tower/

> Sample data notice: vehicles, plates, routes, jobs, customers and deliveries shown by default are fictional sample data, clearly labelled. Connect your own GPS server, AI key, map keys and notification providers to run it on real operations. No subscription to us, no server of ours: your data and credentials stay on your device/browser.

## Download the app

Latest release: https://github.com/sezzo3/logistics-control-tower/releases/latest

- **Windows**: [Logistics.Control.Tower_1.0.0_x64-setup.exe](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_x64-setup.exe) · [MSI](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_x64_en-US.msi)
- **macOS**: [Logistics.Control.Tower_1.0.0_universal.dmg](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_universal.dmg) (Intel + Apple Silicon)
- **Linux**: [AppImage](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_amd64.AppImage) · [.deb](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_amd64.deb) · [.rpm](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower-1.0.0-1.x86_64.rpm)
- **Android**: APK in the release assets (debug build; Google Play later)
- **iOS / Mac App Store**: planned (Apple Developer account + TestFlight)
- **Web**: https://sezzo3.github.io/logistics-control-tower/

Unsigned builds may show an OS warning on first open (Windows SmartScreen / macOS Gatekeeper: right-click → Open). Data stays on your device.

## What it is

A multi-page operations platform (Dashboard, Map, Fleet, Jobs, Planner, Routes, Geofences, History, Drivers, Maintenance, Fuel, Customers, Notifications, Invoices, Documents, Devices, Reports, Admin, Settings) for two sample operations — Europe Freight (50+ vehicles, 3–4 cross-border shipments weekly) and USA Delivery Fleet (100+ vehicles, 8 states) — and for any business that connects its own systems.

## Tracking and maps

- **Bring your own GPS server** — Traccar, generic JSON API or custom endpoint presets in Settings → Server, with test connection, field mapping, refresh interval and plain-language errors. Live mode drives map, fleet table, KPIs, exceptions, device list and AI briefing from real positions.
- **Device Link** — copy-ready tracker endpoints for your server: Traccar/OsmAnd GET, JSON webhook POST, MQTT topic, hardware tracker ports, Traccar Client phone setup.
- **Map providers, bring your own key** — CARTO default (Voyager/Positron/Dark Matter/No Labels), OpenStreetMap and Esri keyless, TomTom, Mapbox, Google Maps, Apple Maps with your own key/token. Fullscreen map, truck icons visible from far zoom, status colours, heading arrows.
- **Realistic heavy-vehicle movement** — sample trucks drive baked-in OSRM highway geometry at HGV speeds (Europe cruise 78–85 km/h, cap 85; USA cap 105), 3x time by default, 1x real-time option, travelled vs remaining route, follow-selected.
- **Manual routes** — add by place search, map click or coordinates with via stops; real OSRM road geometry drawn immediately with distance/driving time; assign vehicles.
- **Geofences + route deviation** — circle/polygon zones (depot/customer/border/restricted), enter/exit/dwell events, restricted and overstay alerts; off-route alerts beyond your threshold.
- **Trip history & playback** — recorded trails, replay with scrub/speed, stops, distance and speed stats, CSV export.

## Dispatch

- **Delivery jobs + live ETA** — pickup/drop, time windows, vehicle/driver/route assignment, status flow to Delivered with proof-of-delivery note; ETA from remaining route distance and current speed; slipping jobs raise exceptions.
- **AI route planner / optimiser** — OSRM road matrix + deterministic optimiser baseline; "Optimise with AI" uses your own AI key to improve assignment/stop order, validated and scored against the baseline, best plan kept with reasoning shown. Apply creates routes, assigns jobs, queues customer notifications.
- **Drivers** — All drivers management (licence, assignment, hours, rest/break warnings) and Driver view phone tab (today's jobs, big status buttons, shift controls, send phone GPS) in one Drivers page.
- **Maintenance** — service due, insurance expiry, inspection selector: MOT (UK), DOT annual inspection (USA), PTI/TÜV/Contrôle Technique/ITV/APK/Muayene (Europe), custom label; due-soon/overdue warnings.
- **Fuel & costs** — fills, L/100 km, cost/km, monthly summary, abnormal-consumption alerts.

## Customers, notifications, CRM

- **Customers** — records linked to jobs, preferred channel, CSV import/export.
- **Notifications outbox** — templates per job event with placeholders, WhatsApp/SMS/email deep links, delivery log with retry, pending badge.
- **Bring your own providers** — Twilio (SMS+WhatsApp), Meta WhatsApp Cloud API, SendGrid, Mailgun, generic HTTP API; per-channel routing, test sends, credentials browser-only and never exported.
- **CRM integration** — webhook (Zapier/Make/n8n/HubSpot style) and direct REST API settings, JSON payload preview, event toggles, delivery log. Nothing auto-sends unless you enable it.

## Money and documents

- **Cost & invoices** — rate cards (default + per customer) auto-price jobs with cost/margin; Invoices page generates branded invoices from delivered jobs: company logo/profile section, VAT, numbering, payment terms, print/PDF, send via providers, Draft/Sent/Paid/Overdue tracking.
- **CSV + real XLSX** — export/import invoices, line items, pricing, rate cards, jobs, customers, fleet, drivers, fuel, maintenance, documents; all-data workbook with one sheet per dataset.
- **Document vault** — upload photos/PDFs (CMR, POD, licence, inspection, insurance, registration, contract), unlimited documents per driver/vehicle/job/customer, expiry warnings, search/filter, storage meter.

## Reporting and AI

- **Performance report** — This week / Last week / This month / Last month / Last 30/60/90 days / Custom range, previous-period comparison, on-time %, km, fuel, revenue/cost/margin, per-vehicle/driver/customer breakdowns, charts, branded PDF/CSV/XLSX.
- **Daily Report Builder + Power Query** — messy export cleaned step by step (dedupe, normalisation, lookup merge, missing-ETA flags), M code in [`power-query/`](power-query/), Excel workbook `logistics-control-tower-workbook.xlsx` with raw/cleaned data, KPI dashboard and full M code.
- **AI layer, bring your own key** — native Claude (Anthropic) plus OpenAI-compatible providers (OpenAI, Venice AI, OpenRouter, custom): daily briefing, Follow & Analyse the Fleet Q&A, per-alert explanations, natural-language filtering, planner optimisation, performance summary. Labelled provider/model, replies in your selected language, offline sample fallback without a key.

## Platform

- **10 languages** — English, Turkish, German, Spanish, French, Portuguese, Polish, Dutch, Italian, Arabic (RTL). Auto-detect first visit, manual choice saved, locale date/number/currency formatting.
- **Admin panel + optional admin login** — vehicles/devices management, alert rules that apply live, bulk CSV import, config export/import, audit log, key management; optional username/password lock (salted hash, idle auto-lock) for Admin/Settings/editing pages.
- **Browser notifications** — opt-in alerts for late/silent/speeding/geofence/off-route/job/document/invoice events, per-category toggles.
- **Desktop & mobile apps (Tauri)** — `desktop/` builds Windows .exe, macOS .dmg, Linux, Android and iOS from the same codebase. GitHub Actions workflow builds installers into a draft Release plus Android APK; iOS/App Store via Mac + Xcode + Apple Developer account. See [`desktop/README.md`](desktop/README.md).

## Screenshots

**Dashboard — Europe Freight KPIs, exception queue, Follow & Analyse**

![Dashboard — Europe Freight KPIs, exception queue, Follow & Analyse](screenshots/01-dashboard.jpg)

**Map — trucks on real highways, selected vehicle**

![Map — trucks on real highways, selected vehicle](screenshots/02-map.jpg)

**Fleet — shipments & vehicles table**

![Fleet — shipments & vehicles table](screenshots/03-fleet.jpg)

**Jobs — create and assign delivery jobs**

![Jobs — create and assign delivery jobs](screenshots/04-jobs.jpg)

**Planner — AI route planner / optimiser**

![Planner — AI route planner / optimiser](screenshots/05-planner.jpg)

**Customers — contacts for notifications**

![Customers — contacts for notifications](screenshots/06-customers.jpg)

**Notifications — customer outbox**

![Notifications — customer outbox](screenshots/07-notifications.jpg)

**Invoices — cost, rate cards and invoices**

![Invoices — cost, rate cards and invoices](screenshots/08-invoices.jpg)

**Documents — document vault with expiry warnings**

![Documents — document vault with expiry warnings](screenshots/09-documents.jpg)

**Drivers — licence, shifts and rest warnings**

![Drivers — licence, shifts and rest warnings](screenshots/10-drivers.jpg)

**History — trip history and playback**

![History — trip history and playback](screenshots/11-history.jpg)

**Routes — add routes drawn on the map**

![Routes — add routes drawn on the map](screenshots/12-routes.jpg)

**Geofences — zones and alerts**

![Geofences — zones and alerts](screenshots/13-geofences.jpg)

**Maintenance — service and inspection due dates**

![Maintenance — service and inspection due dates](screenshots/14-maintenance.jpg)

**Fuel — fills, consumption and cost per km**

![Fuel — fills, consumption and cost per km](screenshots/15-fuel.jpg)

**Devices — Device Link and GPS endpoints**

![Devices — Device Link and GPS endpoints](screenshots/16-devices.jpg)

**Reports — weekly performance report**

![Reports — weekly performance report](screenshots/17-reports-performance.jpg)

**Reports — CSV and XLSX data exports**

![Reports — CSV and XLSX data exports](screenshots/18-reports-exports.jpg)

**Reports — comparison with previous period**

![Reports — comparison with previous period](screenshots/19-reports-comparison.jpg)

**Admin — connection, keys, alert rules and data**

![Admin — connection, keys, alert rules and data](screenshots/20-admin.jpg)

**Admin — vehicles and devices**

![Admin — vehicles and devices](screenshots/21-admin-vehicles.jpg)

**Settings — your own GPS server, map, AI and integrations**

![Settings — your own GPS server, map, AI and integrations](screenshots/22-settings.jpg)

## Run it

Web: open `index.html` or the GitHub Pages link. No build step.
Desktop/mobile: see [`desktop/README.md`](desktop/README.md).

## Sample data

[`sample-data/`](sample-data/) holds messy raw inputs the report builder cleans: duplicate rows, plate spacing/case errors, status typos, mixed date formats, missing ETAs.

## Author

Sezgin Baktiaya — Fraud & OSINT investigations, payments risk and operations data. London.
