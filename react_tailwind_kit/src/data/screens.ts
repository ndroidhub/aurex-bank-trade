export interface AurexScreenDef {
  id: string;
  desktopId: string;
  title: string;
  cluster: string;
  subtitle: string;
  kpiLabel: string;
  kpiValue: string;
  kpiDelta: string;
  isFree: boolean;
}

export const AUREX_CLUSTERS = [
  'Onboarding & KYC',
  'Banking & Balances',
  'Virtual & Metal Cards',
  'Stock Trading Terminal',
  'Portfolio & Wealth',
  'Crypto & Treasury',
  'Cashflow & Budgets',
  'Aurex AI Copilot',
  'Credit, Loans & Tax',
  'Settings & Design System',
] as const;

const RAW_SCREENS: [string, string, string, string, string, string][] = [
  ['001', 'Aurex Mesh Splash', 'Onboarding & KYC', 'Track every position in real time', 'Live Markets', '24/7', 'NASDAQ + NYSE'],
  ['002', 'Dual-Engine Onboarding', 'Onboarding & KYC', 'Neobank + Live Equity Terminal', 'Swept FDIC', '$2.5M', 'SIPC Protected'],
  ['003', 'Zero-Commission Execution', 'Onboarding & KYC', 'Stocks, ETFs, Options & T-Bills', 'Commission', '$0.00', 'NBBO Routed'],
  ['004', 'SIPC & FDIC Protection', 'Onboarding & KYC', 'Up to $2.5M swept FDIC coverage', 'Coverage', '$2,500,000', 'Verified'],
  ['005', 'Sign In / Sign Up Auth', 'Onboarding & KYC', 'Passkey, FaceID & Apple/Google OAuth', 'Auth Speed', '140ms', 'FIDO2 Ready'],
  ['006', '2FA Code Verification', 'Onboarding & KYC', '6-digit authenticator & SMS lock', 'Security', 'AES-256', 'Hardware Key'],
  ['007', 'Biometric & Hardware Key', 'Onboarding & KYC', 'FaceID, TouchID & YubiKey setup', 'Passkeys', '2 Active', 'Trusted'],
  ['008', 'US KYC Identity Check', 'Onboarding & KYC', 'Instant SSN last-4 & ID verification', 'KYC Status', 'Verified', 'US Resident'],
  ['009', 'Plaid Bank Linking', 'Onboarding & KYC', 'Chase, Bank of America, Citi, Wells Fargo', 'Linked', 'Chase ••4829', 'Instant ACH'],
  ['010', 'Investor Risk Profile', 'Onboarding & KYC', 'Tailor AI allocation & funding goals', 'Target Mix', '70/20/10', 'Balanced Growth'],
  ['011', 'Account Balance Overview', 'Banking & Balances', 'Mesh balance card + NVDA/KO/HON/VZ', 'Total Balance', '$12,467.80', '+17.0% ($2,118.63)'],
  ['012', 'Light Mode Balance Hub', 'Banking & Balances', 'Porcelain #F6F7FB dual-theme showcase', 'Total Balance', '$12,467.80', '+17.0% ($2,118.63)'],
  ['013', 'Checking & 4.85% APY', 'Banking & Balances', 'High-yield cash sweep & routing', 'Cash Yield', '4.85% APY', '+$102.40/mo'],
  ['014', 'Multi-Currency FX Pockets', 'Banking & Balances', 'USD, EUR, GBP, JPY live interbank', 'FX Spread', '0.00%', 'Interbank'],
  ['015', 'Instant Top-Up & ACH', 'Banking & Balances', 'Same-day funding from Chase •••• 4829', 'Buying Power', '$24,810.45', 'Instant'],
  ['016', 'P2P & Wire Transfer', 'Banking & Balances', 'Send instant cash or domestic FedWire', 'FedNow', '< 4 sec', 'Zero Fee'],
  ['017', 'Transfer Confirmation', 'Banking & Balances', 'Fee breakdown & biometric sign-off', 'Wire Amount', '$4,250.00', 'Biometric Signed'],
  ['018', 'Live Settlement Tracker', 'Banking & Balances', 'Real-time FedNow & ACH clearing status', 'Clearing', 'Settled', 'TX #94821'],
  ['019', 'Paycheck Auto-Splitter', 'Banking & Balances', 'Route 20% direct deposit into S&P 500', 'Auto-Invest', '20% VOO', 'Active'],
  ['020', 'Joint & Family Vaults', 'Banking & Balances', 'Shared allowances & spending rules', 'Members', '3 Active', 'SF Household'],
];

const EXTRA_TITLES = [
  'Obsidian & Rose Metal Cards', 'Disposable Virtual Card', 'Card Freeze & Limits', 'Merchant & Geo Controls',
  'Apple & Google Wallet', '2% Stock-Back Rewards', 'Recurring Subscriptions', 'Dispute & Chargeback',
  'Travel Mode & FX Calc', 'Metal Card Engraving', 'AMZN Asset Terminal', 'Market Sector Heatmap',
  'Pre-Market & After-Hours', 'Level-2 Order Book', 'Market & Limit Order', 'Stop-Loss & Bracket Order',
  'Fractional & Auto-DCA', 'Options Chain & Greeks', 'Earnings & Price Targets', 'Order Fill Receipt',
  'Portfolio Net Worth', 'Asset Allocation Donut', 'Dividend & DRIP Calendar', 'Realized & Unrealized P&L',
  'Tax-Loss Harvesting', 'Benchmark Comparison', 'Risk VaR & Sharpe Ratio', 'Watchlists & Price Alerts',
  'IPO & Pre-Market Access', 'Auto-Rebalancer Engine', 'Crypto Vault Overview', 'Instant Swap & Bridge',
  'Staking & APY Explorer', 'US Treasury Bond Ladder', 'Gold & Commodities Spot', 'Cold-Storage Whitelist',
  'On-Chain Gas Estimator', 'DeFi Position Tracker', 'Crypto Form 8949 Export', 'Crypto Auto-Invest Rules',
  'Monthly Cashflow Burn', 'Category Breakdown', 'Transaction Search Ledger', 'Smart Merchant Receipt',
  'Zero-Based Budgets', 'Create Budget Rule', 'Round-Ups & Auto-Save', 'Home & Emergency Goals',
  'Bill Pay & Auto-Pay', 'Group Split-Bill Hub', 'Aurex AI Copilot Chat', 'AI Anomaly & Risk Feed',
  'AI Earnings Sentiment', 'Smart Cash-Sweep AI', 'Subscription Negotiator', 'Stress-Test Simulator',
  'NL Stock Screener', 'Weekly Wealth Briefing', 'AI Debt & Credit Planner', 'Quant Signal & Webhook',
  'Portfolio Line of Credit', 'Margin & Loan Calculator', 'Credit Score 792 Monitor', 'US Tax Center (1099-B)',
  'Quarterly Tax Estimator', 'CPA Read-Only Portal', 'Audit-Ready Statements', 'SWIFT & Wire History',
  'Beneficiary & Estate', 'Wealth Protection Hub', 'Account Profile & Tier', 'Security & Sessions',
  'Trade & Push Alerts', 'Linked External Accounts', 'Trading API & FIX Keys', 'Referral $100 Stock Bonus',
  '24/7 Priority Concierge', 'Aurex Black Paywall', 'Empty & Offline States', 'Design Token Specimen',
];

export const AUREX_SCREENS: AurexScreenDef[] = Array.from({ length: 100 }, (_, i) => {
  const num = String(i + 1).padStart(3, '0');
  const cluster = AUREX_CLUSTERS[Math.floor(i / 10)];
  if (i < RAW_SCREENS.length) {
    const r = RAW_SCREENS[i];
    return {
      id: num,
      desktopId: `D${num}`,
      title: r[1],
      cluster: r[2],
      subtitle: r[3],
      kpiLabel: r[4],
      kpiValue: r[5],
      kpiDelta: r[6],
      isFree: i < 15,
    };
  }
  const title = EXTRA_TITLES[i - RAW_SCREENS.length] ?? `Aurex Module ${num}`;
  const isAmzn = num === '031';
  return {
    id: num,
    desktopId: `D${num}`,
    title,
    cluster,
    subtitle: isAmzn ? 'Candlestick chart • Market Cap $242B • P/E 28.1' : `1440×900 Widescreen • ${cluster}`,
    kpiLabel: isAmzn ? 'AMZN Price' : 'Portfolio Net Worth',
    kpiValue: isAmzn ? '$449.04' : '$148,920.00',
    kpiDelta: isAmzn ? '+3.05%' : '+18.4% YTD',
    isFree: i < 15,
  };
});

export const AUREX_ASSETS = [
  { ticker: 'NVDA', name: 'NVIDIA Corporation', price: '$138.60', change: '+4.28%', positive: true },
  { ticker: 'AMZN', name: 'Amazon.com, Inc.', price: '$449.04', change: '+3.05%', positive: true },
  { ticker: 'KO', name: 'Coca-Cola Co.', price: '$102.75', change: '-1.14%', positive: false },
  { ticker: 'HON', name: 'Honeywell Intl', price: '$198.40', change: '+2.32%', positive: true },
  { ticker: 'VZ', name: 'Verizon Comm.', price: '$44.85', change: '+1.58%', positive: true },
];
