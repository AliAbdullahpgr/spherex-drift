<div align="center">

# SPHEREx Drift

[![NASA Space Apps 2026](https://img.shields.io/badge/NASA_Space_Apps-2026-0B3D91?style=flat-square)](https://www.spaceappschallenge.org/2026/challenges/planet-x-and-spherex/)
[![Next.js](https://img.shields.io/badge/Next.js-15-000000?style=flat-square&logo=next.js&logoColor=white)](https://nextjs.org/)
[![React](https://img.shields.io/badge/React-19-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5-3178C6?style=flat-square&logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.163-009688?style=flat-square&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)
[![Live demo](https://img.shields.io/badge/Live_demo-spherex--drift.vercel.app-EFAa72?style=flat-square)](https://spherex-drift.vercel.app)
[![GitHub stars](https://img.shields.io/github/stars/AliAbdullahpgr/spherex-drift?style=flat-square&logo=github)](https://github.com/AliAbdullahpgr/spherex-drift/stargazers)

<br/>

**Blink infrared sky images over time so moving and changing objects stand out.**

A NASA Space Apps Challenge 2026 entry for **Planet X and SPHEREx**.

<br/>

[Overview](#overview) &nbsp;•&nbsp; [Screenshots](#screenshots) &nbsp;•&nbsp; [Features](#features) &nbsp;•&nbsp; [Requirements](#requirements) &nbsp;•&nbsp; [Quick Start](#quick-start) &nbsp;•&nbsp; [Repository Layout](#repository-layout) &nbsp;•&nbsp; [Core Components](#core-components) &nbsp;•&nbsp; [Contributing](#contributing) &nbsp;•&nbsp; [License](#license)

</div>

---

## Overview

SPHEREx Drift is a public web tool for inspecting a patch of sky in infrared. Enter coordinates or pick a challenge target, then play WISE and SPHEREx images of that field as a short time-lapse. Objects that move or change brightness become easier to see than they are in a single still frame.

The five required challenge fields ship with prepared **real WISE observations** and calibrated **SPHEREx DR1 spectral mosaics**, so a demo can open without waiting on an archive search. Custom positions still query live NASA/IPAC IRSA and related services.

- Challenge brief: [CHALLENGE.md](CHALLENGE.md)
- Architecture and design notes: [PLAN.md](PLAN.md)
- Backend/frontend API: [CONTRACT.md](CONTRACT.md)
- Prepared-data provenance: [api/prepared/README.md](api/prepared/README.md)
- Live app: [https://spherex-drift.vercel.app](https://spherex-drift.vercel.app)

WISE supplies the time-resolved epochs used for motion and brightness. SPHEREx DR1 mosaics combine observing dates and provide spectral context. The Simulate tool and the offline synthetic demo stay labelled as simulated data.

## Screenshots

| Landing: WISE 0855 blink | Trail: coloured motion composite |
| --- | --- |
| ![WISE 0855 blink view](docs/screenshots/landing.png) | ![WISE 0855 rainbow trail](docs/screenshots/trail.png) |

| Difference view | SPHEREx spectrum |
| --- | --- |
| ![Difference view isolating change](docs/screenshots/difference.png) | ![SPHEREx spectrum panel](docs/screenshots/spectrum.png) |

| Motion finder | Brightness trend |
| --- | --- |
| ![Find movers result for WISE 0855](docs/screenshots/motion.png) | ![RW Aurigae WISE brightness curve](docs/screenshots/brightness.png) |

| Barnard's Star field | Date filmstrip |
| --- | --- |
| ![Barnard's Star infrared field](docs/screenshots/barnard.png) | ![Observation date filmstrip](docs/screenshots/filmstrip.png) |

## Features

### Viewer

- **Blink playback** of aligned cutouts across WISE epochs and SPHEREx bands
- **Trail** composite that tints earlier dates blue and later dates red so movers leave a coloured streak
- **Difference** view that isolates brighter and fainter sources against the static background
- Timeline, date filmstrip, field-of-view control, stretch, invert, and shareable URL state

### Analysis

- **Find movers** searches for straight tracks across loaded dates
- **Spectrum** measures SPHEREx surface brightness versus wavelength at a clicked position
- **Brightness** plots a quick-look WISE trend for variable-star fields
- Gaia stars, motion vectors, survey context images, and catalogue links

### Data

- Prepared real observations for Barnard's Star, Epsilon Indi B, WISE 0855, RW Aurigae, and R Draconis
- Live archive lookup for custom coordinates and object names
- Common TAN grid with north up and east left so frames from different exposures line up
- Labelled simulation tools for exploring detectability

## Requirements

| | Local development |
| --- | --- |
| **Python** | 3.12 or newer |
| **Node.js** | 20 or newer (verified with Node 22) |
| **Memory** | 4 GB minimum |
| **Network** | needed to install packages; preset fields can run from prepared files |
| **Also needed** | `git`, a terminal, and a Chromium-based browser for the UI |

### Stack

- **Frontend:** Next.js App Router, React, TypeScript, Canvas rendering of float32 cutouts
- **Backend:** FastAPI, Astropy, astroquery, reproject, Photutils, NumPy, SciPy
- **Data:** SPHEREx DR1 via NASA/IPAC IRSA, WISE/unWISE via WiseView, Gaia DR3 overlays

## Quick Start

Clone the repository, then start the API and the web app in two terminals.

```bash
git clone https://github.com/AliAbdullahpgr/spherex-drift.git
cd spherex-drift
```

### 1. Backend

```bash
cd api
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --port 8000
```

On Windows PowerShell, activate with `.venv\Scripts\Activate.ps1`.

The API listens on [http://127.0.0.1:8000](http://127.0.0.1:8000). Health check: `GET /health`.

### 2. Frontend

```bash
cd web
npm ci
npm run dev
```

Open [http://localhost:3000](http://localhost:3000). The Next.js dev server proxies `/api/*` to `http://127.0.0.1:8000`.

Optional environment overrides are listed in [`.env.example`](.env.example). Local development works with those defaults.

### 3. Tests and production build

```bash
cd api
.venv/bin/python -m pytest -q tests

cd ../web
npm test
npm run typecheck
npm run build
```

Set `SPHEREX_LIVE=1` to include backend tests that call live archive services.

### Demo walkthrough

1. Open WISE 0855 and play the dates, then switch to **Trail**.
2. Open **Analysis → Motion → Find movers**. The prepared WISE data recovers about 8.2″/year west.
3. Switch to **Difference** to separate changing sources from the background.
4. Open RW Aurigae or R Draconis and use **Brightness** for a relative WISE trend.
5. Open **Spectrum** and click a point in the image for the SPHEREx spectral view.

## Repository Layout

```text
spherex-drift/
├── api/                  # FastAPI backend
│   ├── app/              # Archive access, reprojection, spectra, overlays
│   ├── prepared/         # Real WISE cutouts and SPHEREx DR1 mosaics for the five targets
│   ├── scripts/          # Cache warming and field preparation
│   ├── tests/            # Offline pytest suite
│   └── requirements.txt
├── web/                  # Next.js frontend
│   ├── app/              # App Router pages and global styles
│   ├── components/       # Viewer, timeline, analysis panels
│   ├── e2e/              # Playwright smoke and acceptance scripts
│   ├── lib/              # API client, rendering, motion, photometry
│   └── package.json
├── docs/
│   ├── screenshots/      # Desktop captures of the running app
│   └── submission/       # Space Apps project-page copy and references
├── scripts/deploy.ps1    # Vercel deploy helper
├── CHALLENGE.md
├── CONTRACT.md
├── PLAN.md
├── .env.example
└── README.md
```

## Core Components

- [`web/components/App.tsx`](web/components/App.tsx) — viewer state, playback, targets, and analysis tabs
- [`web/components/Viewer.tsx`](web/components/Viewer.tsx) — canvas sky view, crosshair, and readout
- [`web/lib/render.ts`](web/lib/render.ts) — stretch, trail composite, and difference painting
- [`web/lib/detect.ts`](web/lib/detect.ts) — multi-date mover search
- [`api/app/main.py`](api/app/main.py) — FastAPI routes for frames, images, stacks, and spectra
- [`api/app/wise.py`](api/app/wise.py) — WISE/unWISE epoch cutouts on the shared grid
- [`api/app/mosaic.py`](api/app/mosaic.py) — prepared SPHEREx DR1 spectral mosaics
- [`api/prepared/`](api/prepared/) — real observation files used by the five preset fields

## Contributing

Contributions are welcome.

You can help by:

- reporting bugs with reproduction steps, screenshots, and the target coordinates
- improving archive reliability, caching, or new SPHEREx data-release support
- tightening the viewer, analysis tools, or documentation
- sending focused pull requests with tests for the changed behaviour

If you are making a larger change, open an issue first so the direction stays aligned with the challenge goals.

## License

This repository currently has no license file. Ask the maintainer before redistributing the code.

## Acknowledgments

- NASA SPHEREx, a joint project of JPL/Caltech and KASI, funded by NASA
- NASA WISE/NEOWISE and the WiseView / unWISE services used for time-resolved infrared epochs
- ESA Gaia DR3 for catalogue positions and proper motions
- NASA Space Apps Challenge 2026, **Planet X and SPHEREx**
