/// 100% US Market Localized Mock Data for Aurex Bank & Trade
class AurexAsset {
  final String ticker;
  final String name;
  final String price;
  final String changePct;
  final bool isPositive;
  final String shares;
  final String marketCap;
  final String peRatio;
  final String volume;
  final List<double> spark;

  const AurexAsset({
    required this.ticker,
    required this.name,
    required this.price,
    required this.changePct,
    required this.isPositive,
    required this.shares,
    required this.marketCap,
    required this.peRatio,
    required this.volume,
    required this.spark,
  });
}

class AurexScreenMeta {
  final String id;
  final String title;
  final String cluster;
  final String subtitle;
  final bool isFree;

  const AurexScreenMeta({
    required this.id,
    required this.title,
    required this.cluster,
    required this.subtitle,
    this.isFree = false,
  });
}

class AurexMockData {
  static const String userName = 'Alex Morgan';
  static const String userCity = 'San Francisco, CA';
  static const String portfolioBalance = '\$12,467.80';
  static const String portfolioGain = '▲ 17% (\$2,118.63)';
  static const String netWorth = '\$148,920.00';

  static const List<AurexAsset> assets = [
    AurexAsset(
      ticker: 'NVDA',
      name: 'NVIDIA Corporation',
      price: '\$138.60',
      changePct: '+4.28%',
      isPositive: true,
      shares: '42.5 sh',
      marketCap: '\$3.38T',
      peRatio: '52.4',
      volume: '48.2M',
      spark: [120, 124, 122, 129, 131, 135, 134, 138.6],
    ),
    AurexAsset(
      ticker: 'AMZN',
      name: 'Amazon.com, Inc.',
      price: '\$449.04',
      changePct: '+3.05%',
      isPositive: true,
      shares: '14.0 sh',
      marketCap: '\$242B',
      peRatio: '28.1',
      volume: '28.5M',
      spark: [425, 428, 421, 433, 439, 436, 444, 449.04],
    ),
    AurexAsset(
      ticker: 'KO',
      name: 'Coca-Cola Co.',
      price: '\$102.75',
      changePct: '-1.14%',
      isPositive: false,
      shares: '28.0 sh',
      marketCap: '\$279B',
      peRatio: '25.8',
      volume: '12.4M',
      spark: [106, 105.5, 104.8, 105.2, 103.9, 103.1, 102.9, 102.75],
    ),
    AurexAsset(
      ticker: 'HON',
      name: 'Honeywell International',
      price: '\$198.40',
      changePct: '+2.32%',
      isPositive: true,
      shares: '11.2 sh',
      marketCap: '\$138B',
      peRatio: '22.7',
      volume: '4.1M',
      spark: [190, 191, 193, 192, 195, 196, 197, 198.4],
    ),
    AurexAsset(
      ticker: 'VZ',
      name: 'Verizon Communications',
      price: '\$44.85',
      changePct: '+1.58%',
      isPositive: true,
      shares: '65.0 sh',
      marketCap: '\$188B',
      peRatio: '15.2',
      volume: '18.9M',
      spark: [42.8, 43.1, 43.5, 43.4, 44.0, 44.3, 44.6, 44.85],
    ),
    AurexAsset(
      ticker: 'AAPL',
      name: 'Apple Inc.',
      price: '\$234.18',
      changePct: '+1.92%',
      isPositive: true,
      shares: '22.0 sh',
      marketCap: '\$3.56T',
      peRatio: '33.6',
      volume: '41.7M',
      spark: [226, 228, 227, 230, 231, 232, 233, 234.18],
    ),
  ];

  static const List<Map<String, String>> transactions = [
    {'title': 'Whole Foods Market', 'cat': 'Groceries', 'amt': '-\$142.80', 'time': 'Today, 2:14 PM'},
    {'title': 'NVDA Dividend Payout', 'cat': 'Dividend', 'amt': '+\$84.50', 'time': 'Today, 9:30 AM'},
    {'title': 'Chase Sapphire Auto-TopUp', 'cat': 'Transfer', 'amt': '+\$2,500.00', 'time': 'Yesterday'},
    {'title': 'AWS Cloud Services', 'cat': 'SaaS', 'amt': '-\$68.40', 'time': 'Dec 09'},
    {'title': 'AMZN Fractional Buy', 'cat': 'Trade', 'amt': '-\$450.00', 'time': 'Dec 08'},
  ];

  static const List<String> clusters = [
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
  ];

  static const List<List<String>> screenCatalog = [
    // 001-010: Onboarding & KYC
    ['001', 'Aurex Mesh Splash', 'Onboarding & KYC', 'Track every position in real time'],
    ['002', 'Dual-Engine Onboarding', 'Onboarding & KYC', 'Neobank + Live Equity Terminal'],
    ['003', 'Zero-Commission Execution', 'Onboarding & KYC', 'Stocks, ETFs, Options & T-Bills'],
    ['004', 'SIPC & FDIC Protection', 'Onboarding & KYC', 'Up to \$2.5M swept FDIC coverage'],
    ['005', 'Sign In / Sign Up Auth', 'Onboarding & KYC', 'Passkey, FaceID & Apple/Google OAuth'],
    ['006', '2FA Code Verification', 'Onboarding & KYC', '6-digit authenticator & SMS lock'],
    ['007', 'Biometric & Hardware Key', 'Onboarding & KYC', 'FaceID, TouchID & YubiKey setup'],
    ['008', 'US KYC Identity Check', 'Onboarding & KYC', 'Instant SSN last-4 & ID verification'],
    ['009', 'Plaid Bank Linking', 'Onboarding & KYC', 'Chase, Bank of America, Citi, Wells Fargo'],
    ['010', 'Investor Risk Profile', 'Onboarding & KYC', 'Tailor AI allocation & funding goals'],
    // 011-020: Banking & Balances
    ['011', 'Account Balance Overview', 'Banking & Balances', 'Mesh balance card + NVDA/KO/HON/VZ'],
    ['012', 'Light Mode Balance Hub', 'Banking & Balances', 'Porcelain #F6F7FB dual-theme showcase'],
    ['013', 'Checking & 4.85% APY', 'Banking & Balances', 'High-yield cash sweep & routing'],
    ['014', 'Multi-Currency FX Pockets', 'Banking & Balances', 'USD, EUR, GBP, JPY live interbank'],
    ['015', 'Instant Top-Up & ACH', 'Banking & Balances', 'Same-day funding from Chase •••• 4829'],
    ['016', 'P2P & Wire Transfer', 'Banking & Balances', 'Send instant cash or domestic FedWire'],
    ['017', 'Transfer Confirmation', 'Banking & Balances', 'Fee breakdown & biometric sign-off'],
    ['018', 'Live Settlement Tracker', 'Banking & Balances', 'Real-time FedNow & ACH clearing status'],
    ['019', 'Paycheck Auto-Splitter', 'Banking & Balances', 'Route 20% direct deposit into S&P 500'],
    ['020', 'Joint & Family Vaults', 'Banking & Balances', 'Shared allowances & spending rules'],
    // 021-030: Virtual & Metal Cards
    ['021', 'Obsidian & Rose Metal Cards', 'Virtual & Metal Cards', '3D card deck & instant CVV reveal'],
    ['022', 'Disposable Virtual Card', 'Virtual & Metal Cards', 'One-time burner card for safe checkout'],
    ['023', 'Card Freeze & Limits', 'Virtual & Metal Cards', 'Daily ATM, online & international caps'],
    ['024', 'Merchant & Geo Controls', 'Virtual & Metal Cards', 'Block gambling, crypto or foreign POS'],
    ['025', 'Apple & Google Wallet', 'Virtual & Metal Cards', '1-tap contactless NFC provisioning'],
    ['026', '2% Stock-Back Rewards', 'Virtual & Metal Cards', 'Earn NVDA or AAPL on every swipe'],
    ['027', 'Recurring Subscriptions', 'Virtual & Metal Cards', 'Detect & cancel unused SaaS renewals'],
    ['028', 'Dispute & Chargeback', 'Virtual & Metal Cards', 'Instant provisional credit claim flow'],
    ['029', 'Travel Mode & FX Calc', 'Virtual & Metal Cards', 'Zero foreign transaction fee estimator'],
    ['030', 'Metal Card Engraving', 'Virtual & Metal Cards', 'Custom laser-etched obsidian titanium'],
    // 031-040: Stock Trading Terminal
    ['031', 'AMZN Asset Terminal', 'Stock Trading Terminal', 'Candlestick chart, \$242B Cap, 28.1 P/E'],
    ['032', 'Market Sector Heatmap', 'Stock Trading Terminal', 'Live S&P 500 & NASDAQ treemap'],
    ['033', 'Pre-Market & After-Hours', 'Stock Trading Terminal', 'Extended-hours gapers & volume spike'],
    ['034', 'Level-2 Order Book', 'Stock Trading Terminal', 'Bid/ask depth & time-and-sales tape'],
    ['035', 'Market & Limit Order', 'Stock Trading Terminal', 'Instant execution with buying power'],
    ['036', 'Stop-Loss & Bracket Order', 'Stock Trading Terminal', 'Automated take-profit & trailing stop'],
    ['037', 'Fractional & Auto-DCA', 'Stock Trading Terminal', 'Invest from \$1 weekly into blue chips'],
    ['038', 'Options Chain & Greeks', 'Stock Trading Terminal', 'Calls/Puts, IV, Delta, Theta & Gamma'],
    ['039', 'Earnings & Price Targets', 'Stock Trading Terminal', 'Wall Street consensus & EPS surprise'],
    ['040', 'Order Fill Receipt', 'Stock Trading Terminal', 'Execution price, NBBO & settlement'],
    // 041-050: Portfolio & Wealth
    ['041', 'Portfolio Net Worth', 'Portfolio & Wealth', '\$148,920.00 time-weighted alpha'],
    ['042', 'Asset Allocation Donut', 'Portfolio & Wealth', 'Equities, ETFs, T-Bills & Crypto mix'],
    ['043', 'Dividend & DRIP Calendar', 'Portfolio & Wealth', 'Monthly passive income forecast'],
    ['044', 'Realized & Unrealized P&L', 'Portfolio & Wealth', 'Short-term vs long-term tax lots'],
    ['045', 'Tax-Loss Harvesting', 'Portfolio & Wealth', 'Automated wash-sale safe harvesting'],
    ['046', 'Benchmark Comparison', 'Portfolio & Wealth', 'Aurex Portfolio vs SPY & QQQ'],
    ['047', 'Risk VaR & Sharpe Ratio', 'Portfolio & Wealth', 'Portfolio beta & drawdown analytics'],
    ['048', 'Watchlists & Price Alerts', 'Portfolio & Wealth', 'Multi-condition push & webhook alerts'],
    ['049', 'IPO & Pre-Market Access', 'Portfolio & Wealth', 'Reserve upcoming US tech IPO shares'],
    ['050', 'Auto-Rebalancer Engine', 'Portfolio & Wealth', '1-click drift correction to target %'],
    // 051-060: Crypto & Treasury
    ['051', 'Crypto Vault Overview', 'Crypto & Treasury', 'BTC, ETH, SOL, USDC live custody'],
    ['052', 'Instant Swap & Bridge', 'Crypto & Treasury', 'Zero-slippage routing across L1/L2'],
    ['053', 'Staking & APY Explorer', 'Crypto & Treasury', 'Validator yields up to 6.8% APY'],
    ['054', 'US Treasury Bond Ladder', 'Crypto & Treasury', '5.12% T-Bills backed by US Gov'],
    ['055', 'Gold & Commodities Spot', 'Crypto & Treasury', 'Fractional XAU, XAG & Energy ETFs'],
    ['056', 'Cold-Storage Whitelist', 'Crypto & Treasury', 'Time-locked withdrawal address book'],
    ['057', 'On-Chain Gas Estimator', 'Crypto & Treasury', 'Real-time Gwei & priority fee selector'],
    ['058', 'DeFi Position Tracker', 'Crypto & Treasury', 'LP health factor & impermanent loss'],
    ['059', 'Crypto Form 8949 Export', 'Crypto & Treasury', 'FIFO/LIFO cost-basis tax sync'],
    ['060', 'Crypto Auto-Invest Rules', 'Crypto & Treasury', 'Buy the dip & recurring BTC stack'],
    // 061-070: Cashflow & Budgets
    ['061', 'Monthly Cashflow Burn', 'Cashflow & Budgets', 'Income vs expenses waterfall chart'],
    ['062', 'Category Breakdown', 'Cashflow & Budgets', 'Dining, SaaS, Travel & Housing'],
    ['063', 'Transaction Search Ledger', 'Cashflow & Budgets', 'Filter by merchant, card or tag'],
    ['064', 'Smart Merchant Receipt', 'Cashflow & Budgets', 'Itemized SKU view & warranty vault'],
    ['065', 'Zero-Based Budgets', 'Cashflow & Budgets', 'Live envelope progress & alerts'],
    ['066', 'Create Budget Rule', 'Cashflow & Budgets', 'Cap monthly spend per category'],
    ['067', 'Round-Ups & Auto-Save', 'Cashflow & Budgets', '2x spare change into VOO ETF'],
    ['068', 'Home & Emergency Goals', 'Cashflow & Budgets', 'Target date & milestone projections'],
    ['069', 'Bill Pay & Auto-Pay', 'Cashflow & Budgets', 'Utilities, rent & credit card paydown'],
    ['070', 'Group Split-Bill Hub', 'Cashflow & Budgets', 'Settle dinner & trip expenses in 1 tap'],
    // 071-080: Aurex AI Copilot
    ['071', 'Aurex AI Copilot Chat', 'Aurex AI Copilot', 'Ask about holdings, taxes or cashflow'],
    ['072', 'AI Anomaly & Risk Feed', 'Aurex AI Copilot', 'Unusual spend & concentration alerts'],
    ['073', 'AI Earnings Sentiment', 'Aurex AI Copilot', 'Transcript summary & guidance score'],
    ['074', 'Smart Cash-Sweep AI', 'Aurex AI Copilot', 'Auto-move idle cash to 5.12% T-Bills'],
    ['075', 'Subscription Negotiator', 'Aurex AI Copilot', 'Lower recurring bills automatically'],
    ['076', 'Stress-Test Simulator', 'Aurex AI Copilot', 'Model -20% market or +100bps rate shock'],
    ['077', 'NL Stock Screener', 'Aurex AI Copilot', 'Find high-FCF AI stocks under 30 P/E'],
    ['078', 'Weekly Wealth Briefing', 'Aurex AI Copilot', 'Executive audio & card digest'],
    ['079', 'AI Debt & Credit Planner', 'Aurex AI Copilot', 'Avalanche vs snowball payoff curve'],
    ['080', 'Quant Signal & Webhook', 'Aurex AI Copilot', 'Trigger trades on RSI/MACD crossover'],
    // 081-090: Credit, Loans & Tax
    ['081', 'Portfolio Line of Credit', 'Credit, Loans & Tax', 'Borrow against equities at 5.9% APR'],
    ['082', 'Margin & Loan Calculator', 'Credit, Loans & Tax', 'LTV buffer & liquidation simulator'],
    ['083', 'Credit Score 792 Monitor', 'Credit, Loans & Tax', 'TransUnion & Equifax factor breakdown'],
    ['084', 'US Tax Center (1099-B)', 'Credit, Loans & Tax', 'Consolidated 1099-B/DIV/INT forms'],
    ['085', 'Quarterly Tax Estimator', 'Credit, Loans & Tax', 'IRS Form 1040-ES safe-harbor calc'],
    ['086', 'CPA Read-Only Portal', 'Credit, Loans & Tax', 'Invite your accountant securely'],
    ['087', 'Audit-Ready Statements', 'Credit, Loans & Tax', 'Monthly PDF, CSV & QuickBooks sync'],
    ['088', 'SWIFT & Wire History', 'Credit, Loans & Tax', 'MT103 tracking & FX confirmations'],
    ['089', 'Beneficiary & Estate', 'Credit, Loans & Tax', 'TOD designations & trust Vault'],
    ['090', 'Wealth Protection Hub', 'Credit, Loans & Tax', 'Umbrella & cyber identity coverage'],
    // 091-100: Settings & Design System
    ['091', 'Account Profile & Tier', 'Settings & Design System', 'Alex Morgan • Aurex Black Member'],
    ['092', 'Security & Sessions', 'Settings & Design System', '2FA, active devices & login map'],
    ['093', 'Trade & Push Alerts', 'Settings & Design System', 'Granular fill, dividend & price rules'],
    ['094', 'Linked External Accounts', 'Settings & Design System', 'Manage Plaid & brokerage connections'],
    ['095', 'Trading API & FIX Keys', 'Settings & Design System', 'REST/WebSocket keys & IP allowlist'],
    ['096', 'Referral \$100 Stock Bonus', 'Settings & Design System', 'Invite friends for free NVDA shares'],
    ['097', '24/7 Priority Concierge', 'Settings & Design System', 'Direct licensed advisor live chat'],
    ['098', 'Aurex Black Paywall', 'Settings & Design System', '\$14.99/mo • 5.12% APY & Level-2 Pro'],
    ['099', 'Empty & Offline States', 'Settings & Design System', 'Graceful reconnect & zero-data UX'],
    ['100', 'Design Token Specimen', 'Settings & Design System', 'Dark #07080D & Light #F6F7FB tokens'],
  ];

  static List<AurexScreenMeta> get mobileScreens => screenCatalog
      .asMap()
      .entries
      .map((e) => AurexScreenMeta(
            id: e.value[0],
            title: e.value[1],
            cluster: e.value[2],
            subtitle: e.value[3],
            isFree: e.key < 15, // 15% free starter (001-015)
          ))
      .toList();

  static List<AurexScreenMeta> get desktopScreens => screenCatalog
      .asMap()
      .entries
      .map((e) => AurexScreenMeta(
            id: 'D${e.value[0]}',
            title: '${e.value[1]} (Desktop)',
            cluster: e.value[2],
            subtitle: '1440×900 Widescreen • ${e.value[3]}',
            isFree: e.key < 15, // 15% free starter (D001-D015)
          ))
      .toList();
}
