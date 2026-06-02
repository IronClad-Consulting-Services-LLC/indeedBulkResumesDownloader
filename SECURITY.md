# Security Policy

Thanks for helping keep Indeed CV Downloader and its users safe.

## Supported Versions

Security fixes are applied to the latest release line only. Please upgrade to
the most recent [release](https://github.com/IronClad-Consulting-Services-LLC/indeedBulkResumesDownloader/releases)
before reporting an issue.

| Version | Supported          |
| ------- | ------------------ |
| 4.x     | :white_check_mark: |
| < 4.0   | :x:                |

## Reporting a Vulnerability

**Please do not open a public issue, pull request, or discussion for security
problems** — that discloses the issue before a fix is available.

Instead, report it privately:

- **Preferred:** Use GitHub's private vulnerability reporting —
  [**Report a vulnerability**](https://github.com/IronClad-Consulting-Services-LLC/indeedBulkResumesDownloader/security/advisories/new).
  <!-- Maintainers: enable this under Settings → Code security → "Private vulnerability reporting". -->
- **Alternative:** email the maintainers at `technology@go-ironclad.com`

Please include enough detail to reproduce:

- A description of the issue and its impact
- Affected version(s), OS, and how you installed it (source or release binary)
- Step-by-step reproduction, proof-of-concept, or a minimal example
- Any logs or stack traces (with secrets and candidate data redacted)

### What to expect

- **Acknowledgement** within **3 business days**.
- An initial assessment and severity rating within **7 business days**.
- We practice **coordinated disclosure**: we'll work with you on a fix and a
  disclosure timeline, and credit you in the release notes / advisory unless you
  prefer to remain anonymous.

## Scope & Security Model

This is a **local-first** tool. It runs entirely on your machine, authenticates
to **your own** Indeed Employer account (you log in yourself in a Chrome window),
and downloads resumes you already have access to. There is no backend service,
no telemetry, and no data is sent anywhere except to Indeed.

What this means for security reports:

- **Credentials** are never read or stored by the tool — you authenticate in
  the browser.
- **Session cookies** are cached locally in `logs/indeed_cookies.json` so you
  don't have to log in every run. Treat this file as sensitive (see below).
- **Downloaded resumes and reports** are written under `downloads/` and contain
  candidate personal data (PII).

### In scope

We want to hear about issues such as:

- Arbitrary code execution, command/script injection, or unsafe deserialization
- Leakage of session cookies, tokens, or candidate data to anywhere other than
  the local machine and Indeed
- Path traversal / unsafe filename handling when writing downloaded files
- Vulnerable or compromised dependencies (`requirements*.txt`)
- Weaknesses in the build/release supply chain (`.github/workflows/release.yml`,
  `build.py`, `indeed_downloader.spec`)

### Out of scope

- **Indeed's own website, API, or services** — report those to
  [Indeed](https://www.indeed.com/legal) directly; this project only automates a
  browser you control.
- Using the tool against accounts or candidate data you do **not** own or are not
  authorized to access — that is misuse, not a vulnerability (see *Responsible Use*).
- Release binaries are **unsigned / not notarized**, so macOS Gatekeeper and
  Windows SmartScreen will warn on first launch. This is expected; see below.
- Social engineering, physical access to an unlocked machine, or attacks that
  require an already-compromised host.

## Verifying release binaries

Pre-built executables are produced by GitHub Actions from tagged source via
[`.github/workflows/release.yml`](.github/workflows/release.yml) — you can match
a release to the workflow run that built it. Because the binaries are **not code
signed**, the OS will flag them as coming from an unidentified developer. If you
require a verified chain of trust, **build from source** instead:

```bash
pip install -r requirements-dev.txt
python build.py
```

## Handling sensitive data (for users)

- Protect or delete `logs/indeed_cookies.json` — it can re-establish your Indeed
  session. Cookies typically expire after ~24h.
- The `downloads/` folder holds candidate resumes (PII). Store it securely,
  share it only as permitted, and delete it when no longer needed.
- You are responsible for handling candidate data lawfully (e.g., GDPR/CCPA) and
  in line with Indeed's Terms of Service.

## Responsible Use

This tool is intended for retrieving resumes from **your own** Indeed Employer
account, for legitimate recruiting purposes only. Do not use it to access data
you are not authorized to, to evade rate limits abusively, or in any way that
violates applicable law or Indeed's Terms of Service.
