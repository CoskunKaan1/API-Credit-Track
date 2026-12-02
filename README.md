# Kredi Takip — Internal API Credit Tracking System

A PySide6 & Microsoft SQL Server desktop application for tracking, governing, and simulating internal and external API credit consumption across company departments and teams.

![Overview Screen](docs/images/01_overview.png)

## Key Features

- **Organization & Budget Quotas**: Department → Team → User hierarchy with per-team active budget periods (`TeamBudgets`), configurable `CreditLimit` and `WarnPercent`, and automatic historical period archiving via `dbo.sp_ResetTeamBudget`.
- **API Catalog & Access Control**: Manage internal/external `ApiProviders`, unit-priced `ApiServices` (per request, 1K tokens, page, message), and many-to-many `TeamServiceAccess` permissions.
- **Quota Enforcement & Audit Trail**: Requests exceeding remaining team credits are rejected (`Outcome = 'rejected'`) and logged; failed API calls (`Outcome = 'error'`) are never billed.
- **Real-Time Alerts**: Threshold warnings and limit alerts stored in `Notifications`, surfaced via in-app toast cards, unread navigation badges, and native Windows system tray notifications (`QSystemTrayIcon`).
- **Live Traffic Simulator (`SimulatorPage`)**: Poisson-based virtual user generator with 4 traffic personas (`steady`, `bursty`, `heavy`, `wave`), configurable tick speed, optional auto-reset timer, and live usage feed.
- **Modern Desktop UI**: 7 dedicated pages (Overview, Teams, Services, Usage, Notifications, Simulator, Settings) with Light/Dark theme switching.

## Tech Stack

- **Language & GUI**: Python 3, PySide6 (`>=6.7`)
- **Database**: Microsoft SQL Server (`ApiKrediTakip` database, auto-migrated idempotent schema with 10 tables, `dbo.vw_TeamBudgetStatus`, and `dbo.sp_ResetTeamBudget`) via `pyodbc`
- **Testing**: `pytest` (unit, DB layer, SQL Server integration, simulator, and UI smoke tests)

## Project Structure

```text
SaaS/
├── main.py               # Entry point (core.app.run)
├── config.example.ini    # Sample DB, simulation, and UI configuration
├── requirements.txt
├── core/
│   ├── db/               # Connection, auto-migration, repository, schema.sql
│   ├── services/         # Credit enforcement, event bus, demo seed
│   ├── connectors/       # Simulated API & Poisson virtual-user traffic generator
│   └── ui/               # Main window, dialogs, theme, 7 pages, custom widgets
├── docs/                 # Detailed Turkish documentation & UI screenshots
└── tests/                # Pytest test suite
```

## Getting Started

### Prerequisites

- Python 3.10+
- Microsoft SQL Server (Developer, Express, or Docker)
- **ODBC Driver 18 for SQL Server**

### Installation & Run

```bash
git clone https://github.com/CoskunKaan1/SaaS.git
cd SaaS
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python main.py
```

On first launch, the application automatically creates the `ApiKrediTakip` database, applies `core/db/schema.sql`, and seeds demo data. If SQL Server is unreachable, a connection dialog is displayed.

### Environment Variable Overrides

You can override `config.ini` database settings using environment variables:

`KREDI_DB_SERVER`, `KREDI_DB_NAME`, `KREDI_DB_DRIVER`, `KREDI_DB_USER`, `KREDI_DB_PASSWORD`

### Running Tests

```bash
python -m pytest
```

## Documentation (Turkish)

Detailed guides are available in the [`docs/`](docs/README.md) directory:

- [Kurulum (Installation)](docs/kurulum.md)
- [Kullanım (User Guide)](docs/kullanim.md)
- [Mimari (Architecture)](docs/mimari.md)
- [Veritabanı (Database Schema)](docs/veritabani.md)
- [Test Rehberi (Testing Guide)](docs/test.md)
