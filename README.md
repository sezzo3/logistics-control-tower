# Logistics Control Tower

**Fleet tracking and automated daily reporting — an interactive
portfolio demo by [Sezgin Baktiaya](https://github.com/sezzo3), London.**

> **Sample data notice:** every vehicle, plate, route and delivery in this
> demo is fictional sample data. This project is a recreation demonstrating
> the method behind two real engagements; it contains no client records and
> is not the original client system.

## The work behind the demo

- **Europe Freight** — established automated daily reporting with Excel Power
  Query, saving **1 hour a day** and improving accuracy. Tracked **50+
  vehicles** and **3–4 cross-border Europe shipments weekly**.
- **USA Delivery Fleet** — introduced AI reporting, saving **2 hours a day**
  and improving accuracy. Tracked delivery times for **100+ vehicles across
  8 US states**.

## What the demo does

One program, two modes — Europe Freight and USA Delivery Fleet — built around the same operating loop: messy daily data in,
validated exceptions out, report written automatically.

- **Control tower** — KPI cards, exception queue (late / at-risk / customs
  hold / no-update), searchable fleet table with shipment timelines.
- **Map providers, bring your own key** — CARTO is the default (Voyager / Positron / Dark Matter / No Labels; CARTO tiles require a free API key since Sep 2026, added in Settings). Also OpenStreetMap Standard/Humanitarian and Esri Satellite keyless, plus TomTom, Mapbox, Google Maps and Apple Maps with your own key/token. No key saved = clean OpenStreetMap fallback. Keys stay in your browser.
- **Device Link** — how tracking actually works: GPS tracker / driver phone sends position pings (Traccar/OsmAnd, JSON webhook, MQTT) to an ingestion endpoint feeding the map, table, exceptions and AI briefing. Link a device to a vehicle and run the simulated live feed to see markers move and ping logs fill (demo simulation; in production the endpoint is your own server/Traccar).
- **Daily Report Builder** — watch the Power Query cleaning steps run on
  messy sample data: dedupe, plate/date normalisation, lookup merge,
  missing-ETA flags — then download the daily report as CSV. The M code is
  in [`power-query/`](power-query/).
- **AI layer (bring your own key)** — add your own API key in
  Settings — native Claude (Anthropic) support, plus any OpenAI-compatible
  provider (presets for OpenAI, Venice AI and OpenRouter, or a custom
  endpoint) to generate the **AI daily briefing**, use **Follow & Analyse the Fleet**
  chat, get per-alert explanations, and filter the fleet in natural
  language. Your key is stored only in your browser and calls go directly
  from your browser to your provider. Without a key, a clearly labelled
  offline sample briefing is shown instead.
- **Realistic heavy-vehicle movement** — trucks drive baked-in OSRM highway geometry at HGV speeds (Europe cruise 78–85 km/h), 3x time by default with 1x real-time option, travelled vs remaining route, fullscreen map.
- **Excel workbook** — `logistics-control-tower-workbook.xlsx` in this repo: messy raw data, cleaned outputs, daily report, KPI dashboard and full Power Query M code.
- **Bring your own server** — connect your own Traccar or generic JSON GPS server in Settings (address + optional token, stored only in your browser). Live mode drives map, table, KPIs, exceptions and AI briefing from your real positions. Device Link gives copy-ready tracker endpoints (OsmAnd/Traccar, JSON webhook, MQTT) for your hardware trackers and phones. No subscription needed.
- **Admin panel** — connection status, vehicles & devices management (add/rename/assign/remove), alert rules (silent-after, late threshold, speed limit) applied live, configuration export/import, report download, audit log and key management.
- **Manual routes** — add routes in Admin by place search, clicking the map, or coordinates, with optional stops. Real road geometry (OSRM) is drawn on the map immediately with distance and driving time; assign vehicles to routes. Saved in your browser.
- **Geofences + route-deviation alerts** — circle/polygon zones (depot/customer/border/restricted) drawn on the map with enter/exit/dwell events; vehicles off their assigned route beyond your threshold raise exception alerts.
- **Delivery jobs + live ETA** — Jobs page: pickup/drop, windows, vehicle/route assignment, status flow to Delivered with proof-of-delivery note; live ETA from remaining route distance and current speed, slipping jobs raise exceptions.
- **Trip history & playback** — trails recorded per vehicle (simulation and live polls); History page replays a trip on the map with scrub/speed controls, stops, distance and speed stats, CSV export.
- **Drivers + Maintenance** — driver assignment to vehicles/jobs, hours and rest warnings, licence expiry; per-vehicle service/MOT/insurance due warnings. All in the exception queue.
- **Fuel, notifications, import, admin login** — fuel fills with L/100 km and cost/km, abnormal-consumption alerts; opt-in browser notifications; bulk CSV import for vehicles/drivers/jobs; optional admin password lock (hashed, browser-only).
- **Driver view** — phone-first page: today's jobs, big status buttons, shift controls, send phone GPS to move the assigned vehicle.
- **Customers + notifications + CRM** — customer records linked to jobs, message templates and outbox (WhatsApp/SMS/email), businesses add their own providers (Twilio, Meta WhatsApp, SendGrid, Mailgun, generic HTTP) and CRM webhook/REST integrations.
- **Route planner / optimiser** — assign jobs to vehicles and order stops on real road distances (OSRM); "Optimise with AI" uses your own AI key to improve the plan, validated and scored against the deterministic plan, best one kept.
- **Cost & invoices** — rate cards auto-price jobs with cost/margin; Invoices page generates branded invoices (company logo/profile, VAT, numbering, print/PDF, send via providers), paid/overdue tracking, CSV + real XLSX export/import and all-data workbook.
- **Documents + performance report** — document vault (CMR/POD/licence/inspection/insurance, expiry warnings); weekly performance report with on-time %, km, fuel, revenue/margin, breakdowns, charts, PDF/CSV/XLSX, AI summary. 10 languages.
- **Audit log** — every correction the automation makes, listed.


## Screenshots

**Europe Freight dashboard** — KPIs and exception queue.
![Europe Freight dashboard](screenshots/01-europe-dashboard.jpg)

**USA Delivery Fleet dashboard** — 112 vehicles, 8 states.
![USA Delivery Fleet dashboard](screenshots/02-usa-dashboard.jpg)

**Europe map, full screen** — trucks on real highways.
![Europe map full screen](screenshots/03-europe-map-fullscreen.jpg)

**USA map, full screen** — delivery lanes across 8 states.
![USA map full screen](screenshots/04-usa-map-fullscreen.jpg)

**Map + Follow & Analyse the Fleet** — ask the fleet questions.
![Map and Follow and Analyse the Fleet](screenshots/05-map-and-follow-analyse.jpg)

**Fleet table** — searchable, status filters, GPS badges.
![Fleet table](screenshots/06-fleet-table.png)

**Daily briefing** — exceptions first, generated from the data.
![Daily briefing](screenshots/07-daily-briefing.png)

**Report Builder** — messy export cleaned step by step.
![Report Builder](screenshots/08-report-builder.png)

**Device Link** — how GPS pings feed the tower.
![Device Link](screenshots/09-device-link.jpg)

**How it works** — messy export to daily report.
![How it works](screenshots/10-how-it-works.png)

## Architecture

```
Raw daily data (messy)
  -> Power Query clean + validate        (power-query/*.pq)
  -> Control tower: KPIs, exceptions, Leaflet/OpenStreetMap map
  -> AI API briefing / Q&A               (visitor's own key)
  -> Daily report (CSV / Excel)
```

## Guided demo — what to try (2 minutes)

The live demo explains itself: a **Start here** panel and a step-by-step
guided tour walk you through it. The short version:

1. **Switch modes** — Europe Freight ↔ USA Delivery Fleet (USA).
   Same engine, two operations.
2. **Click an alert** in the exception queue — the vehicle lights up on the
   map and its shipment timeline opens. This is the morning triage view.
3. **Run the Daily Report Builder** — messy sample data goes in; each
   Power Query cleaning step is explained as it runs (dedupe, plate/date
   normalisation, lookup merge, missing-ETA flags); download the report.
4. **Read the daily briefing** — shown offline and labelled as a sample.
   Then open **Settings**, add your own OpenAI-compatible API key, and
   regenerate it live, ask the fleet questions in chat, and click an alert
   for an AI explanation. Your key stays in your browser.
5. **Check the audit log** — every correction the automation made, listed.
   Nothing is silently changed.

## Run it

Open `index.html` in a browser, or use the GitHub Pages deployment.
No build step, no dependencies to install. To enable live AI, open
Settings in the demo and enter a Claude API key, or an OpenAI-compatible base URL, model and
API key, then use **Test connection**.

## Sample data

[`sample-data/`](sample-data/) holds the messy raw inputs the report
builder cleans, so you can inspect exactly what the automation fixes:
duplicate rows, plate spacing/case errors, status typos, mixed date
formats and missing ETAs.

## Skills demonstrated

Excel Power Query (M) · data cleaning and validation · KPI and exception
reporting · AI API integration · Leaflet/OpenStreetMap mapping ·
monitoring and triage design transferred from fraud and payments-risk
operations.

## Author

Sezgin Baktiaya — Fraud & OSINT investigations, payments risk and
operations data. London.
