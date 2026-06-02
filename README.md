# Indeed CV Downloader

![Python](https://img.shields.io/badge/Python-3.8+-blue?logo=python&logoColor=white)
![Selenium](https://img.shields.io/badge/Selenium-4.16-green?logo=selenium&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-yellow)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey)

**Version 3.0.0**

Bulk download all candidate resumes from your Indeed Employer dashboard in one click. No extension, no manual export — just run and go.

## How It Works

1. **Run the script** (or the `.exe`)
2. **Log in** to your Indeed Employer account in the Chrome window that opens
3. **Choose your options** (download mode, which jobs, status filter)
4. **Let it run** — resumes are downloaded as PDFs, organized by job folder

That's it. On the next run, your session is remembered and already-downloaded CVs are skipped.

## Privacy & Security

- **100% local** — All data stays on your machine. Nothing is sent to any external server.
- **No credentials stored** — The script never sees or saves your password. You log in yourself in Chrome.
- **Session cookies only** — Saved locally in `logs/indeed_cookies.json` to avoid re-login. They expire after ~24h.
- **Open source** — You can read every line of code. No telemetry, no analytics, no tracking.

## Standalone Executable (No Python Required)

Pre-built binaries for **Windows**, **macOS**, and **Linux** are published on [GitHub Releases](https://github.com/IronClad-Consulting-Services-LLC/indeedBulkResumesDownloader/releases).

| Platform | Download | How to run |
|----------|----------|------------|
| Windows | `IndeedCVDownloader-windows.exe` | Double-click it |
| macOS | `IndeedCVDownloader-macos.zip` | Unzip, then double-click **Launch IndeedCVDownloader.command** |
| Linux | `IndeedCVDownloader-linux.tar.gz` | Extract, then `./IndeedCVDownloader-linux` |

### macOS

The macOS download is a `.zip`. Unzip it (double-click in Finder), open the folder, and **double-click `Launch IndeedCVDownloader.command`**. The first time, macOS may warn it's from an unidentified developer — click **Open** (or right-click the `.command` → **Open**, or System Settings → Privacy & Security → **Open Anyway**).

> The app is a command-line tool, so it has to run in Terminal — the `.command` launcher does that for you and clears Gatekeeper's quarantine flag automatically. To run it by hand instead: `chmod +x IndeedCVDownloader && xattr -dr com.apple.quarantine IndeedCVDownloader && ./IndeedCVDownloader`

### Windows

Download `IndeedCVDownloader-windows.exe` and double-click it. If SmartScreen warns about an unknown publisher, choose **More info → Run anyway**.

### Linux

```bash
tar -xzf IndeedCVDownloader-linux.tar.gz
./IndeedCVDownloader-linux
```

Then log in to your Indeed Employer account in the Chrome window that opens and follow the menu. Google Chrome must be installed. Place `.env.config` (optional) in the **same folder** as the executable; downloads and logs are created next to it.

> No Python, no configuration required.

## Installation (Python)

### 1. Clone the repository

```bash
git clone https://github.com/YasserLoukniti/indeed-cv-downloader.git
cd indeed-cv-downloader
```

### 2. Install dependencies

```bash
pip install -r requirements.txt
```

### 3. Run

```bash
python indeed_downloader.py
```

Requires **Python 3.8+** and Google Chrome installed.

### 4. (Optional) Custom configuration

```bash
cp .env.example .env.config
```

## Features

### Authentication
- **Automatic**: Chrome opens, you log in once, cookies are captured and reused
- **Session persistence**: Saved cookies are validated on each run — no re-login until they expire
- **Expiry detection**: If cookies are invalid, the script asks you to log in again

### Download Modes
- **Backend (API)** — Fast parallel downloads via Indeed's GraphQL API
- **Frontend (Selenium)** — Slower but more stable, simulates real browser clicks

### Job Selection
- **Single job** — Navigate to a specific job, press Enter
- **All jobs** — Automatically fetches and processes every job from your dashboard

### Smart Features
- **Resume on interruption** — Checkpoint system lets you stop and restart without losing progress
- **Duplicate detection** — Already downloaded CVs are skipped (by name and ID)
- **New candidates only** — On re-run, only downloads CVs added since last time
- **Folder matching** — Matches existing download folders to jobs by name and date
- **Status filter** — Filter jobs by Open, Paused, or Closed
- **Old job filter** — Jobs older than 2 years are skipped (Indeed archives data)
- **Multi-pass fetch** — Bypasses Indeed's 3000 candidate limit using multiple sort strategies
- **Report generation** — Creates `download_report.txt` with stats per job

## Menu Walkthrough

```
╔════════════════════════════════════════════════════════════╗
║         Indeed CV Downloader - Unified Version             ║
╚════════════════════════════════════════════════════════════╝

📥 DOWNLOAD MODE:
   1. Backend (API) - Faster, parallel downloads
   2. Frontend (Selenium) - More stable, simulated clicks

📋 JOB SELECTION MODE:
   1. Single job - You navigate to the desired job
   2. All jobs - Automatically processes every job

📊 JOB STATUS TO PROCESS:
   1. Open only (ACTIVE)
   2. Paused only (PAUSED)
   3. Closed only (CLOSED)
   4. Open + Paused
   5. All (Open + Paused + Closed)
```

### Example: All Jobs Mode

```
145 jobs fetched

Job list:
------------------------------------------------------------
     1. [O] Business Developer
        Date: 22-09-2025 | Candidates: 237
     2. [P] Data Scientist
        Date: 01-07-2025 | Candidates: 550
     3. [F] Marketing Manager
        Date: 15-06-2025 | Candidates: 120
------------------------------------------------------------

JOBS ALREADY PRESENT IN THE DOWNLOADS FOLDER:
============================================================
   [NEW] Data Scientist
         450 processed / 550 fetched (+100 remaining)
   [OK]  Marketing Manager (120/120)

Options:
   [S] SkipAll - Skip ALL existing jobs
   [N] NewOnly - Download only jobs with new candidates
   [K] KeepAll - Download all jobs anyway
```

## Configuration

Edit `.env.config` to customize parameters:

```bash
# Download speeds
DOWNLOAD_DELAY=0.5              # Delay after clicking download button
NEXT_CANDIDATE_DELAY=1.0        # Delay between candidates

# Download settings
MAX_CVS=3000                    # Max CVs to download per job
PARALLEL_DOWNLOADS=10           # Parallel downloads (backend mode)

# Directories
DOWNLOAD_FOLDER=downloads       # Where CVs are saved
LOG_FOLDER=logs                 # Logs and checkpoints
```

## Building from Source

Install dev dependencies (includes PyInstaller):

```bash
pip install -r requirements-dev.txt
```

Build a standalone executable for your current platform:

```bash
python build.py
```

Output is written to `dist/IndeedCVDownloader` (or `dist/IndeedCVDownloader.exe` on Windows).

### Platform notes

- **Windows**: Run `IndeedCVDownloader.exe` from `dist/`
- **macOS / Linux**: `chmod +x dist/IndeedCVDownloader` then run `./dist/IndeedCVDownloader`
- Chrome must be installed; `chromedriver-autoinstaller` downloads a matching driver at runtime
- On macOS, you may need to allow the unsigned binary in **System Settings → Privacy & Security**

Tagged releases (`v*`) are built automatically for all three platforms via GitHub Actions (see `.github/workflows/release.yml`).

## File Structure

```
indeed-cv-downloader/
├── indeed_downloader.py        # Main script (single file, everything included)
├── indeed_downloader.spec      # PyInstaller spec
├── build.py                    # Local build wrapper
├── requirements.txt            # Runtime dependencies
├── requirements-dev.txt        # Build dependencies (PyInstaller)
├── .env.example                # Configuration template
├── .env.config                 # Your configuration (optional, not in git)
├── downloads/                  # Downloaded CVs, organized by job
│   ├── Business Developer (22-09-2025)/
│   │   ├── Jean_Dupont_20251126_154317.pdf
│   │   ├── Marie_Martin_20251126_154320.pdf
│   │   ├── no_cv.txt           # Candidates without CV
│   │   ├── stats.json          # Job download statistics
│   │   └── checkpoint.json     # Resume state for this job
│   └── download_report.txt     # Global download report
└── logs/
    ├── indeed_cookies.json     # Auto-saved session cookies
    └── checkpoint_unified.json # Global resume state
```

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Cookies expired | Just re-run — the script will detect it and ask you to log in again |
| Chrome won't open | Close all existing Chrome windows first |
| Jobs missing from list | Check if the page loaded correctly, increase `PAGE_LOAD_DELAY` |
| Downloads failing | Increase `DOWNLOAD_DELAY` in `.env.config` |
| Script interrupted | Re-run it — checkpoint picks up where you left off |

## Legal & Ethics

- For personal use only
- Respect Indeed's Terms of Service
- Only download CVs you have legitimate access to
- Handle candidate data responsibly per GDPR/privacy laws

## License

MIT License - See LICENSE file for details

## Contributing

Pull requests welcome. For major changes, open an issue first.

---

## Changelog

### v4.0.1 (2026-06-02)

**Improvements:**
- macOS and Linux binaries now ship as archives (`.zip` / `.tar.gz`) that preserve the executable bit
- macOS `.zip` bundles a double-click **Launch IndeedCVDownloader.command** that opens Terminal and clears the Gatekeeper quarantine flag automatically
- Upgraded the GitHub Actions release pipeline to current (Node 24) action versions
- Added per-OS (Windows / macOS / Linux) installation instructions

### v4.0.0 (2026-06-02)

**Breaking Changes:**
- Interface is now **English** (previously French)
- Targets **US (en-US)** Indeed accounts by default (API locale, date parsing, and job-status detection)
- Download report renamed `rapport_telechargement.txt` → `download_report.txt`

**New Features:**
- **Cross-platform standalone binaries** for Windows, macOS, and Linux, built and published automatically via GitHub Actions on tagged releases
- Runs correctly as a frozen executable — config, `downloads/`, and `logs/` resolve next to the binary

**Improvements:**
- Translated all console output, prompts, comments, docstrings, and the generated report to English
- English month/date parsing, English job-status keywords, and matches the English "Download resume" button
- Removed the obsolete traffic-stats workflow and snapshot history

### v3.0.0

**Breaking Changes:**
- **Integrated authentication**: No more browser extension or cookie conversion needed
- Removed `convert_cookies.py` and `ConvertCookies.exe` (no longer needed)
- Single script does everything

**New Features:**
- **Auto-detect login status**: Checks if saved cookies are still valid on startup
- **Interactive login flow**: Opens Chrome and waits for you to log in, then captures cookies automatically
- **Cookie persistence**: Saves cookies to `logs/indeed_cookies.json` for reuse across sessions

**Improvements:**
- Replaced all bare `except: pass` with specific exception types
- Added `PARALLEL_DOWNLOADS` to configuration
- Improved error handling throughout
- Cleaner code organization

### v2.5.0 (2025-11-27)

- Download report generation (`download_report.txt`)
- Job completion tracking with `stats.json`
- Archived candidates handling

### v2.4.0 (2025-11-27)

- Auto-filter jobs older than 2 years
- Track candidates without CV (`no_cv.txt`)

### v2.3.x (2025-11-27)

- Auto-close modals, normalized name matching, duplicate detection fixes

### v2.2.0 (2025-11-27)

- Multi-pass fetch to bypass 3000 candidate limit
- Per-job checkpoint system

### v2.1.0 (2025-11-27)

- Unified single script, interactive menu, HTML table parsing

### v1.0.0 (2025-11-15)

- Initial release
