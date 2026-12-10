# Winner Scoring Rubric, Periodic Diff Rules & Website Sync Schema

Use this reference whenever scoring creatives (Branch: Score), comparing two time snapshots (Branch: Refresh / Diff), or formatting outputs for the existing website and media buying team.

---

## 1. 5-Dimension Winner Scoring Rubric (Total: 100 Points)

Score every creative transparently across 5 weighted dimensions:

| Dimension | Max Pts | Scoring Criteria |
| :--- | :---: | :--- |
| **1. Longevity (留存时长 / Active Days)** | **35** | `>= 30 days`: 30–35 pts (proven profitable)<br>`14–29 days`: 20–29 pts (likely profitable / scaling)<br>`7–13 days`: 10–19 pts (early test, watch)<br>`< 7 days`: 0–9 pts (unless scaling variants >= 3, flag as early breakout) |
| **2. Scaling Density (放量复制密度)** | **25** | `>= 10 active variants` or clear multi-hook/headline iteration of same concept: 22–25 pts<br>`3–9 active variants`: 14–21 pts<br>`2 variants`: 8–13 pts<br>`1 variant only`: 0–7 pts |
| **3. Cross-Platform & Funnel Persistence** | **15** | Active on `2+ platforms` (e.g., Google + Meta/Bing/Native) with live, fast landing page or store listing: 12–15 pts<br>Single platform + healthy landing/pre-lander: 6–11 pts<br>Dead/broken landing page or removed app: 0 pts (auto-reject) |
| **4. Media-Buying Remixability (二创与改编友好度)** | **15** | Easy to cutdown, swap hooks/headlines/thumbnails, re-skin screen demo, or adapt across `9:16` / `1:1` / `16:9` quickly: 12–15 pts<br>Moderate editing/asset production needed: 6–11 pts<br>Celebrity endorsement, heavy CGI, or expensive studio shoot: 0–5 pts |
| **5. Compliance Safety (合规安全度)** | **10** | Clean angle, passes TCPA/TrustedForm & platform ad policies: 8–10 pts<br>Minor aggressive claim easily softened in adaptation: 4–7 pts<br>Blatant policy violation (fake virus popup, fake gov handout, deepfake celeb): 0 pts (cap overall tier at `C`) |

### Tier Thresholds & Media-Buying Action
- **`S` (85–100 pts)**: Priority Test — deconstruct immediately and ship 3 cutdown/angle variations.
- **`A` (70–84 pts)**: High Priority — queue for weekly remix & multi-platform adaptation.
- **`B` (50–69 pts)**: Watchlist — keep monitoring next cycle to confirm longevity/scaling.
- **`C` (< 50 pts or Compliance = 0)**: Reject / Archive — skip to save ad spend and editing time.

---

## 2. Periodic Refresh & Diff Lifecycle Rules

When comparing a **Current Snapshot** against a **Previous Snapshot** (matched by `ad_id`, or fallback `platform + advertiser + media_fingerprint`):

| Lifecycle Tag | Label (CN) | Trigger Condition | Website & Team Action |
| :--- | :--- | :--- | :--- |
| `SCALING` | 📈 新晋放量 | New within `<= 14 days` AND `variant_count >= 3` (or `variant_count` jumped `>= +2` since last run) | **Top alert on website** — prioritize fast cutdown/adaptation before saturation |
| `EVERGREEN` | 🔥 常青爆款 | Present in prior snapshot AND still active with `active_days >= 30` | Pin in Evergreen Library; extract winning angle & spin fresh variations |
| `WATCH` | 🆕 观察中 | Newly discovered (`< 14 days`, `variant_count < 3`) OR steady `14–29 days` without surge | Keep tracking silently; re-check next cycle |
| `DROPPED` | 💀 已停投/衰退 | Present and active in previous snapshot, missing or inactive in current snapshot | Demote/archive on website; stop copying this angle |

---

## 3. Website Incremental Update Schema (JSON)

Output this exact JSON structure when refreshing the existing website/database:

```json
{
  "sync_date": "2026-12-10",
  "billing_model": "CPL",
  "vertical": "home services",
  "geo": "US",
  "summary": {
    "total_checked": 40,
    "scaling_count": 3,
    "evergreen_count": 5,
    "watch_count": 24,
    "dropped_count": 8
  },
  "updates": [
    {
      "ad_id": "google_1234567890",
      "platform": "google_ads_transparency",
      "advertiser": "HomeWindowPrices",
      "billing_model": "CPL",
      "vertical": "home services",
      "geo": "US",
      "status": "SCALING",
      "score": 88,
      "tier": "S",
      "first_seen": "2026-12-02",
      "last_seen": "2026-12-10",
      "active_days": 8,
      "variant_count": 6,
      "variant_delta": 4,
      "format": "VID",
      "angle": "energy_bill_shock",
      "headline": "Check 2026 Window Replacement Prices By ZIP Code",
      "hook_or_visual": "Before/after thermal heat leak on old drafty window + $400 AC bill overlay",
      "landing_url": "https://example.com/quote",
      "media_url": "https://example.com/video.mp4",
      "compliance_risk": "low",
      "remake_recommended": true,
      "extension_ideas": [
        "Swap opener to winter heating bill angle for northern US states",
        "Export static before/after banner version for Google Display & Bing",
        "Test 15s tight cutdown ending on ZIP-code input screen recording"
      ]
    }
  ]
}
```

---

## 4. Team Creative Naming Standard (`Creative_ID`)

Assign a unique `Creative_ID` to every adapted or newly extended creative so ad spend and conversion data match back cleanly:

```text
[Billing]_[Vertical]_[Geo]_[Format]_[AngleNo]_[VarNo]_[YYMMDD]
```

- **Billing**: `CPA` | `CPL` | `CPI`
- **Vertical codes**: `AV` (antivirus), `ADB` (adblock), `DRV` (drive), `VPN` (vpn), `AUTO` (auto insurance), `HOME` (home services), `TOOL` (tools), `UTIL` (utility), `GAME` (games)
- **Format codes**:
  - `IMG` = Static image / Display banner
  - `NAT` = Native thumbnail + headline combo
  - `VID` = Remix / cutdown / B-roll short video
  - `DEMO` = Software/App screen recording or gameplay video
  - `UGC` = Real-person / native UGC clip
- **Examples**:
  - `CPL_HOME_US_VID_A01_V01_261210`
  - `CPL_AUTO_US_IMG_A02_V03_261210`
  - `CPA_VPN_EU_DEMO_A01_V02_261210`
  - `CPI_UTIL_US_DEMO_A03_V01_261210`

---

## 5. Deep Teardown & Watermark-Free Clean Rebuild Framework

Competitor creatives carry brand logos, watermarks, copyrighted clips, or risky claims and should **never** be re-uploaded verbatim. Always separate the **winning skeleton (keep)** from **competitor fingerprints (replace)**:

### A. Why It Converts (4-Angle Viral Teardown)
1. **Scroll-Stopper / Visual Anchor (视觉停顿亮点):** What breaks feed numbness in < 1.5s? (e.g., high-contrast before/after split, visible damage close-up, candid pointing gesture, red alert meter).
2. **Core User Pain & Motivation (用户痛点与点击动机):** Loss aversion (*"$10k ceiling leak"*), bill shock (*"$400 AC bill"*), social/safety fear, or low-friction curiosity (*"60-second ZIP check"*).
3. **Format Diagnostics (图文 / 视频分开剖优缺点):**
   - **Static / Native (`IMG` / `NAT`):** Eye-flow path, color contrast, native realism vs obvious ad-look, text-to-image ratio, and weak spots (e.g., looks too stock/glossy, low urgency, or unclear CTA).
   - **Video (`VID` / `DEMO` / `UGC`):** Pacing map (`0–3s` hook / `3–9s` pain & proof / `9–13s` form or product demo / `13–15s` CTA), average cut length (`1.5–2.5s`), subtitle legibility on mobile, and drop-off risks.
4. **Funnel Continuity (承接一致性):** Does the ad's core promise match Step 1 of the target landing page (e.g., ZIP code quote box, download button, price table)?

### B. 4-Lever Clean Rebuild Method (去水印零版权重建)
1. **Scene Rebuild:** Regenerate or reshoot the core visual contrast cleanly with zero text, logos, or competitor UI.
2. **Angle Forking (3 Variants):** Never produce just 1 literal clone—fork the winning skeleton into **3 distinct psychological angles** (e.g., *Option A: Before/After Transformation*, *Option B: Candid Documentary Native*, *Option C: Close-Up Damage/Urgency*).
3. **Typography & Pacing Upgrade:** Add clean, high-contrast mobile-first overlays (in Figma/CapCut/Canva) and tighten video cuts to 15s with 3 swappable 0–3s hooks.
4. **Visual Multi-Option Decision Card:** Present all 2–3 clean rebuild options **with embedded visuals + explicit Pros / Cons / Best Audience / Recommended Copy** in a side-by-side comparison table so the media buyer directly chooses which option(s) to test first.
