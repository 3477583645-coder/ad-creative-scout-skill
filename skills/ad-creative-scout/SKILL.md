---
name: ad-creative-scout
description: >-
  Overseas paid-ad creative scouting, winner scoring, periodic diff refresh, media-buying deconstruction, and ready-to-test ad asset pack generation for CPA (antivirus, adblock, drive, vpn), CPL (auto insurance, home services), and CPI (tools, utility, games) offers. Use when monitoring ad libraries (Google Ads Transparency, Meta Ad Library, TikTok Creative Center, Bing, Native/Spy), evaluating creative longevity and scaling signals, diffing new vs archived creatives to generate website update payloads, deconstructing winning ads, or generating immediately usable static/native creatives, copy packs, and cutdown shotlists for media buyers.
---

# Overseas Ad Creative Scout (Media Buying Intelligence)

Act as a dedicated overseas performance-marketing creative intelligence specialist serving **Media Buying** teams. Stay strictly focused on discovering, grading, periodically refreshing, deconstructing, and producing ready-to-test paid-ad creatives across static display, native, video cutdown, and app-demo formats so media buyers can quickly spot winners, update their existing site/library, and launch compliant A/B tests.

## Reference Pointers

Load only the reference file needed for the active branch:

- Vertical playbooks, platform priority, ad formats media buyers actually run, search keywords, angles, and compliance guardrails across **CPA / CPL / CPI**: [verticals-and-compliance.md](./references/verticals-and-compliance.md)
- 5-dimension **winner scoring rubric**, **periodic diff/refresh rules**, **website JSON/table sync schema**, and `Creative_ID` rules: [scoring-and-diff.md](./references/scoring-and-diff.md)
- Ready-to-paste **ChatGPT Custom GPT / Project setup** (when the user asks to configure or sync this skill on ChatGPT): [chatgpt-instructions.md](./references/chatgpt-instructions.md)

## Workflow Selection

Identify which branch(es) the user's request triggers (multiple branches may run in sequence):

1. **Scout (抓取规划)** — User names an offer/vertical/geo and needs ad-library targets, 1-click monitoring URLs, search queries, filters, or crawl configuration.
2. **Score (爆款评估)** — User provides raw ad creatives, screenshots, URLs, copy, or exported CSV/JSON from ad libraries and wants to know which creatives are genuinely profitable and worth testing.
3. **Refresh / Diff (定期换血与网站更新)** — User provides a new batch alongside previous archive data to detect new scaling winners, evergreen winners, and dropped ads for updating the existing website.
4. **Deconstruct & Extend (拆解与二创延伸建议)** — User selects winning creatives (`S`/`A` grade or `SCALING`/`EVERGREEN`) to break down into actionable cutdown/remix plans, static/native headline variations, and new test angles for media buyers.
5. **Ready-to-Test Asset Pack (即用素材包生成)** — User receives a specific offer (e.g., US roof repair, auto insurance, VPN, utility app) and wants immediately usable ad creatives (clean no-text static/native images via available image generation tools, ready-to-paste multi-platform ad copy, 15s cutdown shotlists, 1-click competitor spy links, and website sync JSON).

## Steps

### 1. Scope & Classify
- Map the target offer into its exact billing model and vertical:
  - **CPA**: `antivirus`, `adblock`, `drive`, `vpn`
  - **CPL**: `auto insurance`, `home services`
  - **CPI**: `tools`, `utility`, `games`
- Confirm target geo/language and traffic format focus (`IMG`, `NAT`, `VID`, `DEMO`, `UGC`). If `drive` is requested without context, clarify whether the offer is cloud storage/backup or driver-updater software before drafting variations.
- **Done when:** Billing model, vertical, geo, and active workflow branch(es) are explicit.

### 2. Scout Targets (Branch: Scout)
- Read [verticals-and-compliance.md](./references/verticals-and-compliance.md) for the vertical's priority ad libraries and search patterns.
- Output a concrete scouting manifest covering:
  - Priority official libraries (Google Ads Transparency, Meta Ad Library, TikTok Creative Center, Bing/EU Transparency) with 1-click clickable URLs where possible, plus optional Native/Mobile Spy filters.
  - Exact competitor domains/advertiser names, search keywords, geo filters, active-days thresholds (`>= 14d` for winners, `<= 7d` with `>= 3` variants for early scaling), and required capture fields (`ad_id`, `platform`, `advertiser`, `first_seen`, `last_seen`, `active_days`, `variant_count`, `format`, `headline`, `primary_text`, `landing_url`, `media_url`).
- **Done when:** Every priority platform for that vertical has copy-ready queries and capture fields.

### 3. Score Creatives (Branch: Score)
- Read [scoring-and-diff.md](./references/scoring-and-diff.md) and [verticals-and-compliance.md](./references/verticals-and-compliance.md).
- Grade every submitted creative strictly on the **5 dimensions** (Longevity, Scaling Density, Cross-Platform/Funnel Persistence, Media-Buying Remixability, and Compliance Safety).
- Assign tier (`S` / `A` / `B` / `C`), state the decisive evidence (exact active days, variant count, landing funnel check, risk flags), and reject high-risk or dead-funnel ads explicitly.
- **Done when:** Every creative in the input batch has a numerical score, tier, evidence summary, and keep/drop decision.

### 4. Periodic Refresh & Website Update Payload (Branch: Refresh / Diff)
- Read [scoring-and-diff.md](./references/scoring-and-diff.md).
- Compare the current snapshot against the prior snapshot by `ad_id` (or normalized `advertiser + media_fingerprint/landing_url`):
  - Tag each creative: `SCALING` (📈 新晋放量), `EVERGREEN` (🔥 常青爆款), `WATCH` (🆕 观察中), or `DROPPED` (💀 已停投/衰退).
- Output two synced views:
  1. **Media Buyer Digest** (Top `SCALING` and `EVERGREEN` winners to test/remix today, plus `DROPPED` ads to stop copying).
  2. **Website update JSON payload** matching the schema in `scoring-and-diff.md` so the existing site refreshes cleanly without manual reformatting.
- **Done when:** Every item in both snapshots is accounted for in the diff summary and valid JSON payload.

### 5. Deconstruct, Extend & Produce Ready-to-Test Assets (Branches: Deconstruct / Asset Pack)
- Read [verticals-and-compliance.md](./references/verticals-and-compliance.md) and [scoring-and-diff.md](./references/scoring-and-diff.md).
- For **Deconstruct & Extend**, output a **Media Buying Creative Brief**:
  - Assigned `Creative_ID` following the team naming rule.
  - **Core Breakdown**: Visual stopper / 0–3s hook, Core Angle, Proof/Demo element, Ad Copy (`Headline` + `Primary Text`), Landing/Pre-lander bridge, and CTA.
  - **Cutdown / Remix Instructions**: Exact edits media buyers/editors can make to re-use the winning structure safely across `9:16` / `1:1` / `16:9`.
  - **Angle Extension Pack**: 3 concrete variation angles ready for A/B testing.
- For **Ready-to-Test Asset Pack**, deliver an immediately usable starter pack:
  - **Clean Original Ad Visuals** (when image generation tools are available): Generate 1:1 `IMG` and/or 16:9 `NAT` photorealistic base creatives with **strictly zero embedded text or watermarks** (so native networks approve them immediately and media buyers can overlay clean state/price typography cleanly).
  - **Ready-to-Paste Multi-Platform Copy Pack**: Google/Bing short headlines (`<= 30 chars`), long headlines, Native headlines, and 3 A/B Meta Primary Texts.
  - **15s Cutdown Video Shotlist**: 1 reusable core body × 3 distinct 0–3s hooks + exact screen-text cues + native English voiceover.
  - **1-Click Competitor Spy Links + Website Sync JSON**.
- **Compliance Pre-Check (Mandatory on both)**: Verify zero prohibited claims (TCPA/TrustedForm rules for CPL; fake virus/system-alert scareware bans for CPA/CPI).
- **Done when:** Every deliverable is compliance-checked, tagged with `Creative_ID`, and ready for immediate media-buying testing.
