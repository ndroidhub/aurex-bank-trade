# Aurex Bank & Trade — 200-Screen Dual-Platform Fintech & Trading UI Kit

[![Flutter 3.x](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter)](https://flutter.dev)
[![React 18](https://img.shields.io/badge/React-18-61DAFB?style=for-the-badge&logo=react)](https://react.dev)
[![Tailwind CSS](https://img.shields.io/badge/Tailwind-3.4-06B6D4?style=for-the-badge&logo=tailwindcss)](https://tailwindcss.com)
[![Dark Default + Light](https://img.shields.io/badge/Theme-Dark%20Default%20%2B%20Light-FF2A6D?style=for-the-badge)](#design-tokens)
[![Live Demo](https://img.shields.io/badge/Live%20Demo-GitHub%20Pages-00E599?style=for-the-badge)](https://ndroidhub.github.io/aurex-bank-trade/)

> **100 Mobile Screens (Flutter 3.x) + 100 Widescreen `1440×900` Desktop Screens (React + Tailwind CSS & Flutter Desktop) + 7-Page Figma Design System** — engineered in **Crimson Pulse Obsidian** (`#07080D` Dark Default & `#F6F7FB` Light Mode).

- **HelpFru UI Kit Showcase & Guide:** https://helpfru.com/ui-kits/aurex-bank-trade/
- **HelpFru Live Interactive Demo:** https://helpfru.com/ui-kits/aurex-bank-trade/live/
- **HelpFru Free Starter Resources:** https://helpfru.com/free-resources/aurex-bank-trade/
- **GitHub Pages Live Showcase:** https://ndroidhub.github.io/aurex-bank-trade/
- **Gumroad Full 200-Screen Commercial Bundle:** https://ndroidhub.gumroad.com/l/aurex-bank-trade
- **Support & Licensing:** `ndroidhub@tuta.io` • **NdroidHub Studio**

---

## Why Aurex Bank & Trade Exists

Building a modern neobank, multi-currency treasury portal, or retail trading platform almost always breaks down at the UI architecture layer. Teams routinely buy a polished mobile template that looks great on a `390×844` iPhone mockup, only to discover there is no matching desktop trading desk when institutional or web users log in on a `1440×900` monitor. The alternative—combining one Flutter template with an unrelated React admin dashboard—produces mismatched spacing scales, broken dark-mode contrast, inconsistent status pills, and weeks of frontend rework.

**Aurex Bank & Trade** eliminates that split from day one. Every single mobile screen (`001–100`) and desktop screen (`D001–D100`) shares one unified design token specification (`figma_design_kit/design_tokens.json`). Colors, `22px` card radii, `9999px` pill badges, `Plus Jakarta Sans` display headings, and `JetBrains Mono` tabular numerals stay 1:1 synchronized across Flutter 3.x, React + Tailwind CSS, and Figma variables.

Instead of static screenshots or placeholder gray boxes, Aurex ships real coded visualizations: custom `CustomPainter` candlestick charts, radial portfolio allocation rings, multi-currency FX pockets, cashflow bar graphs, interactive order tickets, and working Dark/Light theme switching.

---

## Architecture Overview

```mermaid
flowchart LR
  Tokens["design_tokens.json (Dark #07080D + Light #F6F7FB)"] --> Flutter["100 Mobile + 100 Desktop Flutter 3.x"]
  Tokens --> React["100 Widescreen 1440x900 React + Tailwind"]
  Tokens --> Figma["7-Page Figma Suite & Variables"]
  Flutter --> Web["Auto-Adaptive Showcase (Mobile 412x850 <-> Desktop 1440x900)"]
```

### Key Architectural Pillars

1. **Single Token Source of Truth:** All surface elevations (`#07080D` canvas, `#11131C` cards, `#1A1D2B` elevated sheets), Light Mode surfaces (`#F6F7FB` canvas, `#FFFFFF` cards), and semantic trading hues (`#00E599` bullish, `#FF4D6D` bearish, `#00D2FF` telemetry, `#FF2A6D` Crimson Pulse) originate in `figma_design_kit/design_tokens.json`.
2. **True Dual-Platform Parity:** Mobile screens are built in clean null-safe Dart (`lib/screens/batch_1_screens.dart` through `batch_4_screens.dart`), while desktop screens ship in both React + Tailwind (`react_tailwind_kit/src/`) and Flutter Desktop (`lib/screens/desktop_100_screens.dart`).
3. **High-Frequency Financial Rendering:** Live price tickers and order books use `FontFeature.tabularFigures()` in Flutter and `tabular-nums` in Tailwind CSS so numbers never jitter horizontally during WebSocket updates.
4. **Adaptive Showcase Router:** Running the Flutter app automatically detects viewport width, launching the `412×850` mobile phone frame on narrow viewports or the widescreen `1440×900` trading console on desktop screens, complete with a floating screen switcher.

---

## Complete 10-Cluster Screen Matrix (200 Screens Total)

| Cluster | Mobile IDs | Desktop IDs | Core Modules & Flows Included |
| :--- | :--- | :--- | :--- |
| **1. Onboarding & KYC** | `001–010` | `D001–D010` | Crimson Pulse mesh splash, Passkey/FaceID login, 2FA TOTP, US/Global KYC upload, Plaid bank linking, investor risk profile |
| **2. Banking & Balances** | `011–020` | `D011–D020` | Coral-Pink mesh balance overview (`$12,467.80`), Light Mode hub (`012`), 4.85% APY high-yield vault, multi-currency FX pockets |
| **3. Virtual & Metal Cards** | `021–030` | `D021–D030` | Obsidian & Rose virtual/metal cards, instant freeze toggle, merchant spend caps, single-use card generator, 2% NVDA stock-back |
| **4. Stock Trading Terminal** | `031–040` | `D031–D040` | `AMZN $449.04` cyan-emerald candlestick terminal, Level-2 order book, market/limit/stop-loss tickets, options chain, extended hours |
| **5. Portfolio & Wealth** | `041–050` | `D041–D050` | `$148.9K` net worth overview, asset allocation ring, dividend calendar, benchmark comparison, automated tax-loss harvesting |
| **6. Crypto & Treasury** | `051–060` | `D051–D060` | BTC/ETH/SOL custody dashboard, 5.12% US T-Bill ladder, cold-storage vault, staking yield tracker, institutional wire settlement |
| **7. Cashflow & Budgets** | `061–070` | `D061–D070` | Monthly burn-rate bars, zero-based budget envelopes, spare-change round-ups, recurring subscription detector, group split-bill |
| **8. Aurex AI Copilot** | `071–080` | `D071–D080` | Quant AI portfolio chat, idle cash-sweep optimizer, macro stress-test simulator, earnings summary cards, anomaly alerts |
| **9. Credit, Loans & Tax** | `081–090` | `D081–D090` | 5.9% SBLOC securities-backed credit line, 792 credit score gauge, repayment scheduler, Form 1099-B/DIV/INT tax export center |
| **10. Settings & Tokens** | `091–100` | `D091–D100` | Instant Dark/Light switcher, Aurex Black tier paywall, biometric security log, API webhook keys, live Design Token Specimen |

---

## Deep Dive Into Every Screen Cluster

### Cluster 1: Onboarding, Biometrics & KYC Compliance (`001–010` / `D001–D010`)
First impressions make or break regulated finance apps. Cluster 1 opens with an atmospheric Crimson Pulse mesh splash screen featuring Dynamic Island safe-area clearance, then moves cleanly into email/passkey sign-in, biometric FaceID/TouchID prompts, SMS and authenticator 2FA verification, government ID document capture, investor suitability questionnaires, and instant bank linking flows. On desktop (`D001–D010`), those flows expand into split-pane institutional onboarding consoles with live compliance progress sidebars.

### Cluster 2: Core Banking & Multi-Currency Treasury (`011–020` / `D011–D020`)
Cluster 2 anchors everyday money movement. Screen `011` showcases the signature Coral-Pink gradient balance card (`$12,467.80`) paired with quick actions (`Top Up`, `Transfer`, `Convert`) and clean transaction rows, while Screen `012` demonstrates exact Light Mode (`#F6F7FB` / `#FFFFFF`) parity. Additional screens cover multi-currency pockets (`USD`, `EUR`, `GBP`, `JPY`), `4.85% APY` high-yield savings vaults, wire routing details, and downloadable monthly PDF statements.

### Cluster 3: Virtual, Metal & Team Spend Cards (`021–030` / `D021–D030`)
Modern neobanks differentiate through card controls. Cluster 3 renders sleek Obsidian and Rose card previews with tap-to-reveal CVV/PAN protection, instant freeze switches, per-merchant spend limits, disposable single-use virtual cards for online subscriptions, Apple/Google Wallet provisioning, and automated `2%` stock-back rewards routing directly into equities.

### Cluster 4: Institutional-Grade Stock Trading Terminal (`031–040` / `D031–D040`)
Cluster 4 is engineered for active market participants. Featuring the `AMZN $449.04` Cyan-Emerald Candlestick Terminal, traders get crisp `CustomPainter` OHLCV candlesticks, timeframe chips (`1D`, `1W`, `1M`, `3M`, `1Y`, `ALL`), interactive crosshair inspection, Level-2 bid/ask depth ladders, market/limit/stop-loss order tickets, fractional share calculators, and options chain Greeks.

### Cluster 5: Portfolio Analytics & Wealth Management (`041–050` / `D041–D050`)
Beyond single-ticker execution, long-term investors need portfolio clarity. Cluster 5 delivers a `$148.9K` net worth command center, custom radial allocation rings (`Equities`, `Fixed Income`, `Crypto`, `Cash`), upcoming dividend payout calendars, S&P 500 benchmark overlays, cost-basis lot breakdowns, and automated tax-loss harvesting recommendations.

### Cluster 6: Crypto Custody & US Treasury Ladder (`051–060` / `D051–D060`)
Bridging traditional fixed income with digital assets, Cluster 6 pairs BTC/ETH/SOL custody screens and cold-storage withdrawal locks with a `5.12%` US Treasury Bill ladder builder, maturity timeline cards, and institutional multi-sig approval queues.

### Cluster 7: Cashflow Telemetry & Smart Budgeting (`061–070` / `D061–D070`)
For personal finance and CFO cash-burn tracking, Cluster 7 renders monthly inflow vs. outflow bar charts, category spending caps, zero-based budget envelopes, automated spare-change round-up rules, recurring subscription audit lists, and peer-to-peer bill splitting.

### Cluster 8: Aurex AI Quant Copilot (`071–080` / `D071–D080`)
Cluster 8 integrates contextual financial intelligence without gimmicky chat clutter. Users can query portfolio concentration risk, simulate interest-rate or market-drawdown stress tests, review automated idle cash-sweep suggestions, and read structured earnings-call bullet summaries directly inside clean elevated cards.

### Cluster 9: Securities-Backed Credit, Loans & Tax Center (`081–090` / `D081–D090`)
Cluster 9 covers borrowing against assets and year-end compliance: a `5.9%` SBLOC portfolio line-of-credit slider, live LTV margin health meters, credit score tracking (`792`), amortization schedules, and one-click `1099-B`, `1099-DIV`, and `1099-INT` tax document exports.

### Cluster 10: System Settings, Paywall & Live Token Specimen (`091–100` / `D091–D100`)
Cluster 10 completes the product lifecycle with notification preferences, session device management, API key vaults, the `Aurex Black` membership upgrade paywall, an instant Dark/Light theme switcher, and an interactive **Design Token Specimen** screen (`100` / `D100`) where engineers can inspect every color, font weight, and border radius live.

---

## Design Tokens & Visual System (`Crimson Pulse Obsidian`)

Financial interfaces fail when pure `#000000` backgrounds create harsh OLED halation or when dark surfaces lack clear depth separation. **Aurex Bank & Trade** uses a disciplined three-tier dark surface hierarchy paired with crisp `1px` hairline borders (`rgba(255,255,255,0.08)`), while Light Mode shifts cleanly onto cool porcelain (`#F6F7FB`) and pure white cards (`#FFFFFF`).

| Token Category | Token Key | Dark Mode (Default) | Light Mode | Usage |
| :--- | :--- | :--- | :--- | :--- |
| **Background Canvas** | `canvas` | `#07080D` | `#F6F7FB` | Full viewport scaffold backdrop |
| **Card Surface** | `surface` | `#11131C` | `#FFFFFF` | Primary balance cards, charts, tables |
| **Elevated Popover** | `elevated` | `#1A1D2B` | `#EEF0F7` | Tooltips, dropdowns, active chips |
| **Primary Brand** | `primary` | `#FF2A6D` | `#E11D5A` | Primary CTAs, active tabs, highlights |
| **Telemetry Cyan** | `cyan` | `#00D2FF` | `#0284C7` | Sparklines, neutral telemetry badges |
| **Bullish Emerald** | `emerald` | `#00E599` | `#059669` | Gains, filled orders, live status pills |
| **Bearish Crimson** | `crimson` | `#FF4D6D` | `#E11D48` | Losses, stop-loss lines, margin alerts |
| **Display Font** | `typography.display` | `Plus Jakarta Sans` | `Plus Jakarta Sans` | Headings, balances, section titles |
| **Monospace Font** | `typography.mono` | `JetBrains Mono` | `JetBrains Mono` | Tickers, card digits, timestamps |

### Tabular Numerals & Zero-Jitter Order Books
In live trading interfaces, proportional fonts make price columns shift horizontally whenever a `1` changes to an `8`. Aurex enforces `FontFeature.tabularFigures()` in Flutter (`lib/theme/aurex_theme.dart`) and `tabular-nums` in Tailwind CSS (`react_tailwind_kit/src/`) across every price cell, portfolio total, and FX quote.

<details>
<summary>Inspect Full JSON Design Token Sample (figma_design_kit/design_tokens.json)</summary>

```json
{
  "brand": "Aurex Bank & Trade",
  "defaultTheme": "dark",
  "color": {
    "brand": {
      "primary": { "value": "#FF2A6D" },
      "primaryLight": { "value": "#E11D5A" },
      "coral": { "value": "#FF6B4A" },
      "violet": { "value": "#6C4DFF" },
      "cyan": { "value": "#00D2FF" },
      "emerald": { "value": "#00E599" },
      "crimson": { "value": "#FF4D6D" }
    },
    "dark": {
      "canvas": { "value": "#07080D" },
      "surface": { "value": "#11131C" },
      "elevated": { "value": "#1A1D2B" }
    },
    "light": {
      "canvas": { "value": "#F6F7FB" },
      "surface": { "value": "#FFFFFF" },
      "elevated": { "value": "#EEF0F7" }
    }
  },
  "radius": {
    "card": { "value": "22px" },
    "pill": { "value": "9999px" }
  }
}
```

</details>

---

## Flutter `CustomPainter` & High-Performance Charting

Generic third-party chart packages often drop frames during `60–120 Hz` touch scrubbing and fight custom dark-mode styling. Aurex paints candlesticks, area sparklines, cashflow bar graphs, and radial portfolio rings using dedicated `CustomPainter` widgets (`lib/widgets/aurex_components.dart`):

- **`RepaintBoundary` Isolation:** Each chart canvas sits inside its own repaint boundary so live crosshair scrubs never trigger widget rebuilds on surrounding order buttons or headers.
- **Pre-Allocated `Paint` Objects:** Bullish fills, bearish fills, and `1px` wick strokes are reused cleanly to keep garbage collection idle during long market sessions.
- **Pixel-Snapped Wicks & Volume Strips:** Centerlines align cleanly on `@2x`/`@3x` displays, with subtle `22%`-opacity volume histograms anchored to the bottom `18%` of the chart area.
- **Safe-Area Clearance:** Mobile device frames respect Dynamic Island top safe areas and iOS bottom home indicators (`SafeArea` padding on all order confirmation sheets).

---

## Desktop React + Tailwind Architecture (`1440×900` Trading Console)

While mobile screens prioritize single-thumb reach and clean vertical scrolling, widescreen desktop workstations (`D001–D100`) unlock dense multi-column workflows without crowding the viewport. Inside `react_tailwind_kit/`, every desktop module follows three disciplined layout rules:

1. **Three-Tier Responsive Breakpoints:** Compact laptops (`1024px–1279px`) collapse secondary watchlists into slide-over drawers, standard workstations (`1280px–1439px`) display dual-column account and chart panels, and full trading desks (`1440px+`) expand into three-pane terminals combining navigation, live candlestick depth, and instant order execution.
2. **Keyboard-First Power Analyst Navigation:** Order entry inputs, timeframe selectors, and modal confirmation drawers preserve clear `focus-visible` outlines and predictable `Tab` / `Escape` behavior so active traders can execute workflows without touching a trackpad.
3. **CSS Custom Property Token Bridge:** Rather than scattering raw hex values across JSX templates, `react_tailwind_kit/src/index.css` maps `:root` (Light Mode `#F6F7FB`) and `.dark` (Dark Default `#07080D`) variables directly to `design_tokens.json`, guaranteeing instant theme switches with zero layout shift.

---

## Backend API, WebSocket Feeds & Production Integration Guide

When connecting **Aurex Bank & Trade** to live banking rails (Plaid, Stripe Treasury, Wise) or brokerage market feeds (Polygon, Alpaca, Binance WebSockets), keep three production engineering habits in place:

- **Integer Minor-Unit Ledger Math:** Store currency balances in integer cents or satoshis inside your Dart and TypeScript models, formatting decimal display strings only at the leaf presentation widget so multi-currency FX math never suffers floating-point rounding drift.
- **100ms WebSocket Tick Batching:** Market-open bursts can emit dozens of price messages per second. Buffer incoming quotes in a symbol map and flush UI updates on a steady `100ms–150ms` cadence so scroll physics and touch gestures remain smooth.
- **Explicit Connection Status Badges:** Pair live price headers with clear `LIVE` (`#00E599`), `DELAYED` (amber), and `RECONNECTING` (`#FF4D6D`) badges so users never place orders against stale quotes during network handoffs.

---

## Quick Start (Flutter + React/Tailwind + Figma)

### 1. Run the Flutter Mobile, Desktop & Web App

```bash
# Clone the starter repository
git clone https://github.com/ndroidhub/aurex-bank-trade.git
cd aurex-bank-trade

# Install Dart & Flutter dependencies
flutter pub get

# Run static analysis & widget smoke tests
dart analyze lib test
flutter test

# Launch on connected mobile device, desktop, or Chrome
flutter run
```

### 2. Run the React + Tailwind Widescreen Desktop Kit (`1440×900`)

```bash
cd react_tailwind_kit
npm install
npm run dev
```

Open the local Vite URL in your browser to switch between all `100` widescreen desktop modules, toggle Dark (`#07080D`) and Light (`#F6F7FB`) themes, and test interactive layouts.

### 3. Import the 7-Page Figma Design System

1. Open Figma and create a new design file (or import the `.svg` pages inside `figma_design_kit/figma_community_7page_suite/`).
2. Load `figma_design_kit/design_tokens.json` using any standard W3C Design Tokens / Variables plugin (`Tokens Studio` or native Figma Variables JSON import).
3. Follow `figma_design_kit/Figma_Import_Guide.md` to map Light and Dark variable modes across your components.

---

## Repository Structure

```text
aurex-bank-trade/
├── lib/
│   ├── main.dart                     # Adaptive showcase entrypoint & theme state
│   ├── data/aurex_mock_data.dart     # Realistic multi-currency, ticker & ledger fixtures
│   ├── navigation/aurex_router.dart  # Connected Navigator & screen switcher
│   ├── screens/
│   │   ├── batch_1_screens.dart      # Mobile screens 001–025 (Onboarding, Banking, Cards)
│   │   ├── batch_2_screens.dart      # Mobile screens 026–050 (Trading & Portfolio)
│   │   ├── batch_3_screens.dart      # Mobile screens 051–075 (Crypto, Cashflow, AI)
│   │   ├── batch_4_screens.dart      # Mobile screens 076–100 (Credit, Tax, Settings)
│   │   └── desktop_100_screens.dart  # Desktop Flutter screens D001–D100
│   ├── theme/aurex_theme.dart        # Dark (#07080D) & Light (#F6F7FB) ThemeData
│   └── widgets/aurex_components.dart # CustomPainter charts, cards, badges & order UI
├── react_tailwind_kit/               # Widescreen 1440x900 React + Vite + Tailwind suite
├── figma_design_kit/                 # design_tokens.json + 7-Page Figma SVG suite
├── mobile_flutter_sample/            # Lightweight standalone Flutter starter sample
├── desktop_react_tailwind_sample/    # Lightweight standalone React starter sample
├── Screenshots/                      # Clean 16 Mobile + 14 Desktop UI previews
├── test/widget_test.dart             # Automated Flutter widget & theme smoke tests
├── BUYER_DOCUMENTATION.md            # Setup, customization & deployment handbook
└── COMMERCIAL_AGENCY_LICENSE.md      # Full commercial & client project license
```

---

## Related Engineering Guides & Free Browser Utilities (HelpFru)

Pair **Aurex Bank & Trade** with these companion engineering articles and zero-signup developer tools on HelpFru:

- **Aurex Bank & Trade Full Showcase & Guide:** https://helpfru.com/ui-kits/aurex-bank-trade/
- **Dark Mode Candlestick Charts in Flutter (`CustomPainter` Guide):** https://helpfru.com/blog/finance/dark-mode-candlestick-charts-flutter-custompainter/
- **Multi-Currency Fintech Design Tokens (Flutter & React Guide):** https://helpfru.com/blog/engineering/multi-currency-fintech-design-tokens-flutter-react/
- **JSON to Dart Model & TypeScript Generator:** https://helpfru.com/coding-tools/converters/json-to-dart-typescript-generator/
- **SaaS MRR, Churn & Runway Calculator:** https://helpfru.com/calculators/finance/saas-metrics/saas-mrr-churn-runway-calculator/
- **OpenGraph & Twitter 1200×630 Card Auditor:** https://helpfru.com/tools/seo/og-social-card-preview-generator/

---

## Free Starter vs. Full Commercial 200-Screen Bundle

| Feature | Free Starter (`GitHub / HelpFru`) | Full Bundle (`Gumroad`) |
| :--- | :--- | :--- |
| **Flutter Mobile Screens** | Curated starter flows & shell | **All `100` screens** (`001–100`) |
| **React + Tailwind Desktop** | Starter layout & token shell | **All `100` widescreen screens** (`D001–D100`) |
| **CustomPainter Charts** | Sample candlestick & balance card | **All `24` custom painters & gauges** |
| **Figma Design System** | Core `design_tokens.json` | **Full 7-Page Figma Suite + Variables** |
| **Dark & Light Themes** | Included (`#07080D` + `#F6F7FB`) | Included (`#07080D` + `#F6F7FB`) |
| **Commercial Client Rights** | Evaluation & personal prototypes | **Unlimited Commercial & Agency License** |

- **Download Free Starter:** https://helpfru.com/free-resources/aurex-bank-trade/
- **Unlock Full 200-Screen Bundle:** https://ndroidhub.gumroad.com/l/aurex-bank-trade

---

## Verification & Quality Benchmarks

Before every release, **Aurex Bank & Trade** is validated against strict engineering gates:

- `dart analyze lib test` — **0 errors, 0 warnings**
- `flutter test` — **All widget and theme smoke tests passing**
- `npm run build` (`react_tailwind_kit/`) — **Clean Vite + TypeScript production bundle**
- **Responsive Viewport Verification** — Tested across `390×844` mobile, `412×850` frame preview, `1280×720` laptop, and `1440×900` widescreen desktop monitors in both Dark Default and Light Mode.

---

## Frequently Asked Questions

### Does Aurex Bank & Trade support both Dark Mode and Light Mode out of the box?
Yes. **Crimson Pulse Obsidian** (`#07080D` canvas + `#11131C` cards) is set as the default institutional theme, paired with a complete `#F6F7FB` Light Mode palette synced across Flutter, React/Tailwind, and `design_tokens.json`.

### Are the trading charts and gauges real coded components?
Yes. Flutter mobile and desktop screens use custom `CustomPainter` implementations for candlesticks, area sparklines, cashflow bars, and radial gauges, while the React/Tailwind kit uses crisp SVG and responsive utility layouts with local interactive state.

### How do I customize the brand colors for my own fintech product?
Edit the `brand` and `dark`/`light` color keys inside `figma_design_kit/design_tokens.json`, then update the matching constants in `lib/theme/aurex_theme.dart` and `react_tailwind_kit/src/index.css`. Because all `200` screens reference semantic theme tokens rather than hardcoded hex values, your entire app updates cleanly.

### Can I use Aurex Bank & Trade for commercial client work or SaaS products?
Yes. Purchasing the full bundle on Gumroad (`https://ndroidhub.gumroad.com/l/aurex-bank-trade`) grants a Commercial Agency License covering commercial apps, client projects, and SaaS dashboards. Redistribution or resale of the raw UI kit itself is prohibited; see `COMMERCIAL_AGENCY_LICENSE.md` for full terms.

### Where can I get support or report an issue?
Email **NdroidHub Studio** directly at `ndroidhub@tuta.io` or open an issue on this repository with your Flutter/Node version and reproduction steps.

---

<p align="center">
  Built by <strong>NdroidHub Studio</strong> • <a href="https://helpfru.com/ui-kits/aurex-bank-trade/">HelpFru Showcase</a> • <a href="https://ndroidhub.gumroad.com/l/aurex-bank-trade">Get Full 200-Screen Bundle</a>
</p>
