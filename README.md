# VibeCode SEO Generator (Premium)

A premium single-page prototype for an Artemis-style SEO generation workflow.

## Easiest way to open
```bash
cd /workspace/bandlab
./open.sh
```
- This starts a local server on `http://localhost:4173`.
- On Linux desktops, it will try to open the browser automatically.
- You can pass a custom port: `./open.sh 8080`

## Manual open options
- Double-click `index.html` to open directly in your browser, or
- Run:
  ```bash
  python3 -m http.server 4173
  ```
  then visit `http://localhost:4173`.

## What it includes
- Campaign input panel (keyword, intent, locale, competitors, tone, target word count).
- Premium KPI dashboard (SEO score, intent match, entity depth, risk flags).
- Auto-generated assets:
  - title/meta/canonical suggestions
  - SERP-aware outline
  - internal linking and entity coverage checklist
  - FAQ JSON-LD schema block
  - exportable prompt pack for LLM writing workflows
- JSON export of campaign configuration and scores.
