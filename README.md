# Logistics Control Tower

I built this to track fleets and do the daily reporting in one place.

Try it here: https://sezzo3.github.io/logistics-control-tower/

It opens with sample data — a European freight operation and a US delivery fleet — so you can click around and see how it works. If you want to use it for real, connect your own GPS server and your own AI key in Settings. Nothing is stored anywhere except your own browser or device.

## Download

- Windows: [setup.exe](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_x64-setup.exe) · [MSI](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_x64_en-US.msi)
- Mac: [dmg](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_universal.dmg)
- Linux: [AppImage](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_amd64.AppImage) · [.deb](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower_1.0.0_amd64.deb) · [.rpm](https://github.com/sezzo3/logistics-control-tower/releases/download/v1.0.0/Logistics.Control.Tower-1.0.0-1.x86_64.rpm)
- Android: [APK](https://github.com/sezzo3/logistics-control-tower/releases/tag/v1.0.0)

The apps are not signed yet, so Windows and Mac will warn you the first time you open them. That is normal for unsigned apps.

## What is in it

A dashboard with the problems that need attention first, a live map, the fleet list, jobs with ETAs, a route planner, customers, customer notifications, invoices, documents, drivers, trip history, routes, geofences, maintenance, fuel, GPS devices, reports, an admin panel and settings.

It works in 10 languages.

There is also an Excel workbook (`logistics-control-tower-workbook.xlsx`) with the Power Query daily report I used to do by hand, plus the M code in `power-query/` and sample data in `sample-data/`.

— Sezgin Baktiaya, London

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
