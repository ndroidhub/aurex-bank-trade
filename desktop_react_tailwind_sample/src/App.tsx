import { useEffect, useState } from 'react';
import { Moon, Sun, Search, TrendingUp, ShieldCheck, ArrowUpRight } from 'lucide-react';
import { AUREX_ASSETS, AUREX_CLUSTERS, AUREX_SCREENS } from './data/screens';

export default function App() {
  const [dark, setDark] = useState(true); // Dark Mode Default
  const [activeIdx, setActiveIdx] = useState(10); // D011 Account Balance Overview
  const [tf, setTf] = useState('6M');
  const [side, setSide] = useState<'Buy' | 'Sell'>('Buy');
  const [qty, setQty] = useState(10);

  useEffect(() => {
    const path = window.location.pathname;
    const match = path.match(/D?(\d{3})/i);
    if (match) {
      const idx = Math.min(99, Math.max(0, parseInt(match[1], 10) - 1));
      setActiveIdx(idx);
      if (idx === 11) setDark(false); // D012 Light Mode Showcase
    }
  }, []);

  useEffect(() => {
    document.documentElement.classList.toggle('dark', dark);
  }, [dark]);

  const screen = AUREX_SCREENS[activeIdx];
  const activeClusterIdx = Math.floor(activeIdx / 10);

  return (
    <div className="min-h-screen w-full bg-[#F6F7FB] text-[#0B0E17] dark:bg-[#07080D] dark:text-[#F8FAFC] flex font-sans">
      {/* Persistent Left Navigation Sidebar */}
      <aside className="w-64 shrink-0 border-r border-black/10 dark:border-white/10 bg-white dark:bg-[#11131C] p-5 flex flex-col">
        <div className="flex items-center gap-3 mb-7">
          <div className="w-9 h-9 rounded-xl bg-gradient-to-br from-[#FF6B4A] via-[#FF2A6D] to-[#6C4DFF] flex items-center justify-center text-white font-extrabold">
            A
          </div>
          <div>
            <div className="font-extrabold text-base tracking-tight">Aurex</div>
            <div className="text-[11px] text-[#5A6275] dark:text-[#8B92A5]">Bank & Trade OS</div>
          </div>
        </div>

        <nav className="flex-1 space-y-1 overflow-y-auto">
          {AUREX_CLUSTERS.map((cluster, idx) => {
            const active = idx === activeClusterIdx;
            return (
              <button
                key={cluster}
                onClick={() => setActiveIdx(idx * 10)}
                className={`w-full text-left px-3 py-2.5 rounded-xl text-xs font-semibold flex items-center gap-2.5 transition ${
                  active
                    ? 'bg-[#FF2A6D]/15 text-[#E11D5A] dark:text-white border border-[#FF2A6D]/30'
                    : 'text-[#5A6275] dark:text-[#8B92A5] hover:bg-black/5 dark:hover:bg-white/5'
                }`}
              >
                <span className={`w-1.5 h-1.5 rounded-full ${active ? 'bg-[#FF2A6D]' : 'bg-current opacity-40'}`} />
                <span className="truncate">{cluster}</span>
              </button>
            );
          })}
        </nav>

        <div className="mt-4 p-3 rounded-2xl bg-[#EEF0F7] dark:bg-[#1A1D2B] border border-black/5 dark:border-white/10 flex items-center gap-3">
          <div className="w-8 h-8 rounded-full bg-[#FF2A6D] text-white text-xs font-bold flex items-center justify-center">
            AM
          </div>
          <div className="min-w-0">
            <div className="text-xs font-bold truncate">Alex Morgan</div>
            <div className="text-[10px] text-[#5A6275] dark:text-[#8B92A5]">Aurex Black • SF</div>
          </div>
        </div>
      </aside>

      {/* Main Widescreen Workspace */}
      <div className="flex-1 flex flex-col min-w-0">
        {/* Top Bar */}
        <header className="h-16 border-b border-black/10 dark:border-white/10 bg-white dark:bg-[#11131C] px-6 flex items-center justify-between gap-4">
          <div className="flex items-center gap-3 min-w-0">
            <span className="px-2.5 py-1 rounded-full bg-[#FF2A6D] text-white text-xs font-bold">
              {screen.desktopId}
            </span>
            <h1 className="text-base font-extrabold truncate">{screen.title}</h1>
            <span className="text-xs text-[#5A6275] dark:text-[#8B92A5] hidden md:inline">• {screen.cluster}</span>
          </div>

          <div className="flex items-center gap-3">
            <select
              value={activeIdx}
              onChange={(e) => setActiveIdx(Number(e.target.value))}
              className="bg-[#EEF0F7] dark:bg-[#1A1D2B] border border-black/10 dark:border-white/10 rounded-xl px-3 py-1.5 text-xs font-semibold"
            >
              {AUREX_SCREENS.map((s, idx) => (
                <option key={s.desktopId} value={idx}>
                  {s.desktopId} • {s.title}
                </option>
              ))}
            </select>

            <div className="hidden lg:flex items-center gap-2 px-3 py-1.5 rounded-xl bg-[#EEF0F7] dark:bg-[#1A1D2B] border border-black/10 dark:border-white/10 text-xs text-[#5A6275] dark:text-[#8B92A5]">
              <Search className="w-3.5 h-3.5" />
              <span>Search NVDA, AMZN, ⌘K</span>
            </div>

            <span className="px-2.5 py-1 rounded-full bg-[#00E599]/15 text-[#059669] dark:text-[#00E599] text-[11px] font-bold">
              LIVE NASDAQ
            </span>

            <button
              onClick={() => setDark((d) => !d)}
              className="p-2 rounded-xl bg-[#EEF0F7] dark:bg-[#1A1D2B] border border-black/10 dark:border-white/10"
              aria-label="Toggle theme"
            >
              {dark ? <Sun className="w-4 h-4" /> : <Moon className="w-4 h-4" />}
            </button>
          </div>
        </header>

        {/* 3-Column Bento Grid */}
        <main className="flex-1 p-6 grid grid-cols-12 gap-5">
          {/* Left + Center (8 cols) */}
          <div className="col-span-12 lg:col-span-8 flex flex-col gap-5">
            <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
              {/* Coral-Pink Mesh Balance Card */}
              <div className="rounded-3xl p-6 text-white bg-gradient-to-br from-[#FF6B4A] via-[#FF2A6D] to-[#6C4DFF] flex flex-col justify-between min-h-[172px]">
                <div className="flex items-center justify-between text-xs font-semibold text-white/85">
                  <span>{screen.kpiLabel}</span>
                  <span className="px-2.5 py-0.5 rounded-full bg-white/20 flex items-center gap-1">
                    <ShieldCheck className="w-3 h-3" /> FDIC $2.5M
                  </span>
                </div>
                <div>
                  <div className="text-4xl font-extrabold tracking-tight tabular-nums">{screen.kpiValue}</div>
                  <div className="text-xs font-semibold text-white/90 mt-1">{screen.kpiDelta}</div>
                </div>
              </div>

              {/* Cyan-Emerald AMZN Asset Card */}
              <div className="rounded-3xl p-6 text-white bg-gradient-to-br from-[#0EA5E9] via-[#00D2FF] to-[#00E599] flex flex-col justify-between min-h-[172px]">
                <div className="flex items-center justify-between text-xs font-semibold">
                  <span>AMZN • Amazon.com, Inc.</span>
                  <span className="text-white/85">4.85% APY Sweep</span>
                </div>
                <div>
                  <div className="text-4xl font-extrabold tracking-tight tabular-nums">$449.04</div>
                  <div className="text-xs font-semibold text-white/95 mt-1">
                    ▲ +3.05% • Market Cap $242B • P/E 28.1 • Vol 28.5M
                  </div>
                </div>
              </div>
            </div>

            {/* Interactive Candlestick Chart Panel */}
            <div className="flex-1 rounded-3xl p-6 bg-white dark:bg-[#11131C] border border-black/10 dark:border-white/10 flex flex-col justify-between">
              <div className="flex items-center justify-between gap-4 mb-4">
                <div>
                  <h2 className="text-base font-extrabold">{screen.title} — Live Market Depth</h2>
                  <p className="text-xs text-[#5A6275] dark:text-[#8B92A5]">{screen.subtitle}</p>
                </div>
                <div className="flex items-center gap-1.5">
                  {['1D', '1W', '1M', '6M', '1Y'].map((item) => (
                    <button
                      key={item}
                      onClick={() => setTf(item)}
                      className={`px-3 py-1.5 rounded-lg text-xs font-bold ${
                        tf === item
                          ? 'bg-[#FF2A6D] text-white'
                          : 'bg-[#EEF0F7] dark:bg-[#1A1D2B] text-[#5A6275] dark:text-[#8B92A5]'
                      }`}
                    >
                      {item}
                    </button>
                  ))}
                </div>
              </div>

              {/* SVG Candlestick Visualization */}
              <svg viewBox="0 0 600 200" className="w-full h-56 overflow-visible">
                {[40, 80, 120, 160].map((y) => (
                  <line key={y} x1="0" y1={y} x2="600" y2={y} stroke="currentColor" strokeOpacity="0.08" />
                ))}
                {Array.from({ length: 24 }, (_, i) => {
                  const up = (i + activeIdx) % 3 !== 0;
                  const h = 24 + ((i * 19 + activeIdx * 7) % 60);
                  const y = 110 - h / 2 + Math.sin(i * 0.6) * 35;
                  const x = i * 24 + 12;
                  const color = up ? '#00D2FF' : '#FF2A6D';
                  return (
                    <g key={i}>
                      <line x1={x} y1={y - 12} x2={x} y2={y + h + 12} stroke={color} strokeWidth="2" opacity="0.7" />
                      <rect x={x - 6} y={y} width="12" height={h} rx="3" fill={color} />
                    </g>
                  );
                })}
              </svg>

              <div className="grid grid-cols-2 md:grid-cols-5 gap-3 mt-4">
                {AUREX_ASSETS.map((a) => (
                  <div
                    key={a.ticker}
                    className="p-3 rounded-2xl bg-[#EEF0F7] dark:bg-[#1A1D2B] border border-black/5 dark:border-white/10"
                  >
                    <div className="flex items-center justify-between">
                      <span className="text-xs font-extrabold">{a.ticker}</span>
                      <span className={`text-[11px] font-bold ${a.positive ? 'text-[#00E599]' : 'text-[#FF4D6D]'}`}>
                        {a.change}
                      </span>
                    </div>
                    <div className="text-sm font-bold mt-1 tabular-nums">{a.price}</div>
                  </div>
                ))}
              </div>
            </div>
          </div>

          {/* Right Column: Order Ticket & Allocation (4 cols) */}
          <div className="col-span-12 lg:col-span-4 flex flex-col gap-5">
            <div className="rounded-3xl p-5 bg-white dark:bg-[#11131C] border border-black/10 dark:border-white/10">
              <div className="grid grid-cols-2 gap-2 mb-4">
                {(['Buy', 'Sell'] as const).map((s) => (
                  <button
                    key={s}
                    onClick={() => setSide(s)}
                    className={`py-2.5 rounded-xl text-xs font-bold ${
                      side === s
                        ? s === 'Buy'
                          ? 'bg-[#00E599] text-[#07080D]'
                          : 'bg-[#FF2A6D] text-white'
                        : 'bg-[#EEF0F7] dark:bg-[#1A1D2B] text-[#5A6275] dark:text-[#8B92A5]'
                    }`}
                  >
                    {s} AMZN
                  </button>
                ))}
              </div>
              <div className="flex items-center justify-between text-xs font-bold mb-2">
                <span>Shares: {qty}</span>
                <span className="text-[#00D2FF] font-mono tabular-nums">${(qty * 449.04).toFixed(2)}</span>
              </div>
              <input
                type="range"
                min={1}
                max={50}
                value={qty}
                onChange={(e) => setQty(Number(e.target.value))}
                className="w-full accent-[#FF2A6D] mb-4"
              />
              <button className="w-full py-3 rounded-xl bg-[#FF2A6D] text-white text-xs font-bold flex items-center justify-center gap-1.5">
                <TrendingUp className="w-4 h-4" />
                Execute {side} Order ({qty} Shares)
              </button>
            </div>

            <div className="rounded-3xl p-5 bg-white dark:bg-[#11131C] border border-black/10 dark:border-white/10 flex-1 flex flex-col justify-between">
              <div className="flex items-center justify-between mb-3">
                <span className="text-sm font-extrabold">Portfolio Allocation</span>
                <ArrowUpRight className="w-4 h-4 text-[#00E599]" />
              </div>
              <div className="space-y-3 text-xs">
                {[
                  { name: 'US Equities (NVDA, AMZN)', pct: '42%', color: 'bg-[#FF2A6D]' },
                  { name: 'Tech ETFs (QQQ, VOO)', pct: '28%', color: 'bg-[#00D2FF]' },
                  { name: 'US Treasury Bills (5.12%)', pct: '18%', color: 'bg-[#00E599]' },
                  { name: 'Crypto Cold Vault', pct: '12%', color: 'bg-[#6C4DFF]' },
                ].map((row) => (
                  <div key={row.name} className="flex items-center justify-between">
                    <span className="flex items-center gap-2">
                      <span className={`w-2.5 h-2.5 rounded-full ${row.color}`} />
                      {row.name}
                    </span>
                    <span className="font-bold tabular-nums">{row.pct}</span>
                  </div>
                ))}
              </div>
              <div className="mt-4 pt-4 border-t border-black/10 dark:border-white/10 text-[11px] text-[#5A6275] dark:text-[#8B92A5]">
                Net Worth: <strong className="text-[#0B0E17] dark:text-white">$148,920.00</strong> • San Francisco, CA
              </div>
            </div>
          </div>
        </main>
      </div>
    </div>
  );
}
