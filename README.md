# Aurex Bank & Trade — 200-Screen Dual-Platform Fintech & Trading UI Kit

[![Flutter 3.x](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter)](https://flutter.dev)
[![React 18](https://img.shields.io/badge/React-18-61DAFB?style=for-the-badge&logo=react)](https://react.dev)
[![Tailwind CSS](https://img.shields.io/badge/Tailwind-3.4-06B6D4?style=for-the-badge&logo=tailwindcss)](https://tailwindcss.com)
[![Dark Default + Light](https://img.shields.io/badge/Theme-Dark%20Default%20%2B%20Light-FF2A6D?style=for-the-badge)](#design-tokens)

> **100 Mobile Screens (Flutter 3.x) + 100 Widescreen `1440×900` Desktop Screens (React + Tailwind CSS & Flutter Desktop) + Figma Design Tokens** — crafted in **Crimson Pulse Obsidian** (`#07080D` Dark Default & `#F6F7FB` Light Mode).

- **HelpFru UI Kit Showcase:** `https://helpfru.com/ui-kits/aurex-bank-trade/`
- **Gumroad Complete Bundle:** `https://ndroidhub.gumroad.com/l/aurex-bank-trade`
- **Support:** `ndroidhub@tuta.io` • **NdroidHub Studio**

---

## Architecture Overview

```mermaid
flowchart LR
  Tokens["design_tokens.json (Dark #07080D + Light #F6F7FB)"] --> Flutter["100 Mobile + 100 Desktop Flutter 3.x"]
  Tokens --> React["100 Widescreen 1440x900 React + Tailwind"]
  Tokens --> Figma["Figma Community Suite & Variables"]
  Flutter --> Web["Auto-Adaptive Showcase (Mobile 412x850 <-> Desktop 1440x900)"]
```

## 10-Cluster Screen Matrix (200 Screens Total)

| Cluster | Mobile IDs | Desktop IDs | Highlights |
| :--- | :--- | :--- | :--- |
| 1. Onboarding & KYC | `001–010` | `D001–D010` | Mesh Splash, Passkey/FaceID Auth, US KYC, Plaid Bank Link |
| 2. Banking & Balances | `011–020` | `D011–D020` | Coral-Pink Mesh Balance (`$12,467.80`), Light Hub (`012`), 4.85% APY, FX |
| 3. Virtual & Metal Cards | `021–030` | `D021–D030` | Obsidian & Rose Cards, Freeze/Limits, 2% NVDA Stock-Back |
| 4. Stock Trading Terminal | `031–040` | `D031–D040` | `AMZN $449.04` Cyan-Emerald Candlestick Terminal, Level-2, Options |
| 5. Portfolio & Wealth | `041–050` | `D041–D050` | `$148.9K` Net Worth, Allocation Ring, Dividends, Tax-Loss Harvesting |
| 6. Crypto & Treasury | `051–060` | `D051–D060` | BTC/ETH/SOL Custody, 5.12% US T-Bill Ladder, Cold Storage |
| 7. Cashflow & Budgets | `061–070` | `D061–D070` | Monthly Burn, Zero-Based Envelopes, Round-Ups, Split-Bill |
| 8. Aurex AI Copilot | `071–080` | `D071–D080` | Quant AI Chat, Cash-Sweep Optimizer, Stress-Test Simulator |
| 9. Credit, Loans & Tax | `081–090` | `D081–D090` | 5.9% SBLOC Credit Line, 792 Score, Form 1099-B/DIV/INT |
| 10. Settings & Tokens | `091–100` | `D091–D100` | Dark/Light Switcher, Aurex Black Paywall, Design Token Specimen |

## Quick Start

```bash
# Flutter (Mobile + Desktop + Web Preview)
flutter pub get
flutter run

# React + Tailwind Widescreen Desktop Kit
cd react_tailwind_kit
npm install
npm run dev
```

<details>
<summary>Design Tokens Preview (Crimson Pulse Obsidian — Dark Default + Light)</summary>

```json
{
  "primary": "#FF2A6D",
  "cyan": "#00D2FF",
  "emerald": "#00E599",
  "darkCanvas": "#07080D",
  "darkSurface": "#11131C",
  "lightCanvas": "#F6F7FB",
  "lightSurface": "#FFFFFF"
}
```

</details>
