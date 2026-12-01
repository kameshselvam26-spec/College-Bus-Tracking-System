# CampusTransit — R.M.D. Engineering College Bus Tracker

A multi-page college bus tracking web app built with **HTML, CSS, JavaScript, C and SQLite**.
The initial bus route and stop timetable is seeded in C from the supplied R.M.D. Engineering College
**Bus Routes 2026–2027** photo.

## What this version does

- Loads 13 bus route services from the college timetable, including the paired services 235/235A and 263/265.
- Provides separate Host/Admin and Student login pages.
- Lets students register with name, roll number, department, year, phone, email, route and boarding stop.
- Shows the student's assigned route, current host-reported stop, status, delay-adjusted ETA and full stop timetable.
- Lets the Host set a bus to Scheduled, Running, Delayed, Not Available or Maintenance.
- Lets the Host select the last reported stop, set delay minutes, add a reason and driver name.
- Sends in-app notifications to students registered on the affected route when the Host publishes an update.
- Keeps a host activity history in SQLite.
- Offers optional browser GPS sharing from a phone/device travelling with the bus. Students can open the latest GPS coordinates on OpenStreetMap.
- Refreshes student tracking automatically every 15 seconds.

**There is no seat allocation, no seat booking and no payment module.**

## Important timing note

The image provides exact times for some stops only. Those printed times are retained exactly. Where a stop has no time printed beside it, the app estimates a time by interpolating between nearby printed timetable times. Such entries are marked **Est.** in the UI. The estimated times are planning estimates, not official timings. The Host can publish a delay and current-stop update to adjust the student's ETA.

The paper timetable does not contain actual GPS coordinates, driver names or bus capacities. Driver name can be entered by the Host. For location tracking, the Host must manually report the current stop or start GPS sharing from a device physically travelling with the bus.

## Project structure

```text
college-bus-tracker/
├── backend/
│   └── server.c              # C HTTP server, API, SQLite schema and route seed data
├── frontend/
│   ├── index.html            # Landing page and role-based login
│   ├── register.html         # Student registration
│   ├── student.html          # Student tracking dashboard
│   ├── host.html             # Host / Admin dashboard
│   └── assets/
│       ├── css/styles.css
│       └── js/
│           ├── common.js
│           ├── index.js
│           ├── register.js
│           ├── student.js
│           └── host.js
├── data/                     # SQLite DB is created here on first run
├── Makefile
├── build.bat
├── run.bat
└── README.md
```

## Demo accounts

| Role | Username | Password |
|---|---|---|
| Host / Admin | `admin` | `admin123` |
| Student | `23CS001` | `student123` |

The demo student is assigned to Route 211 and boards at Adyar Depot. New students can register from the landing page.

## Run on Windows (VS Code)

1. Install **GCC/MinGW-w64** and the **SQLite development package**. With MSYS2, install the UCRT64 GCC and SQLite packages, then make sure `gcc`, `sqlite3.h` and `libsqlite3` are available in the terminal PATH/toolchain.
2. Open this project folder in VS Code.
3. Open a terminal in the project root.
4. Run `build.bat`.
5. Run `run.bat`.
6. Open `http://localhost:8080` in your browser.

If port 8080 is already in use, run `bus_server.exe 8081` and open `http://localhost:8081`.

## Run on Linux / macOS

Install GCC/Clang and the SQLite development library, then from the project root:

```bash
make
./bus_server 8080
```

Open `http://localhost:8080`.

## How Host updates reach students

1. Host signs in using the Host/Admin tab.
2. Select a route in **Publish a bus update**.
3. Select the bus status and its last reported stop; add delay minutes if required.
4. If the bus is **Not Available** or under **Maintenance**, enter a reason. The app then notifies every registered student on that route.
5. Students see the alert and updated bus status on their dashboard. The page refreshes every 15 seconds.

For a live GPS point, open the Host dashboard on a phone mounted in or travelling on the bus, select the correct route, and press **Start GPS**. Allow location access. GPS works on `localhost` or a secure HTTPS website; browsers normally block geolocation on ordinary HTTP LAN addresses. If HTTPS is not configured, use the manual current-stop update.

## Database

SQLite database file: `data/bus_tracker.db`. It is created automatically at first startup. The C code seeds all college routes using `INSERT OR IGNORE`, so host updates are preserved across restarts.

To reset the demo data, stop the server and delete `data/bus_tracker.db` (and any `-wal` / `-shm` files). The database and initial demo student will be recreated at next startup.

## Notes before real college deployment

This is a runnable academic project baseline, not a hardened public production service. The demo password hash is intentionally lightweight and must be replaced with Argon2id or bcrypt for production. Deploy behind HTTPS, restrict host accounts, use individual staff credentials, add rate limiting and audit/backup procedures, and mount a reliable GPS device in each bus if continuous vehicle tracking is required. A browser on a student's phone cannot discover a bus's GPS location unless a device on that bus shares it.
