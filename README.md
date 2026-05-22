# Rozana Fashion Buying Workflow (GitHub Pages + Supabase)

Sequential 3-stage buying review tool. Pure static HTML on GitHub Pages, data + photos in Supabase.

## Files

```
rozana-buying-github/
├── index.html      ← Single-page UI; talks to Supabase directly from the browser
├── config.js      ← Edit this with your Supabase URL + ANON key (the only file you change)
├── schema.sql     ← Paste into Supabase SQL editor once, on first setup
├── SETUP.md       ← START HERE — full deployment guide (~10 min)
└── README.md      ← This file
```

## Open `SETUP.md` to deploy.

## Architecture

```
Browser (index.html on GitHub Pages)
       │
       │ Reads window.ROZANA_CONFIG from config.js
       │ Calls Supabase client SDK (CDN-loaded) using the ANON key
       ▼
Supabase
   ├── Postgres (submissions, items tables) ─── full audit trail
   └── Storage (buying-photos bucket)        ─── photo files
```

No server code. No build step. No env vars. The ANON key is meant to be embedded in client-side code — Supabase's design assumes this.

## Flow

Buyer fills items + photos → Submit creates rows in `submissions` and `items`, uploads photos to Storage, returns 3 stage URLs → each reviewer (Design Lead → Category Head → Final Approver) opens their URL, marks verdicts (writes update directly to Supabase), forwards next link. Read-only summary URL is always available.
