import 'package:flutter/material.dart';
import '../data/aurex_mock_data.dart';
import '../theme/aurex_theme.dart';
import '../widgets/aurex_components.dart';

/// 100 Widescreen 1440×900 Desktop Screens (D001–D100) — Distinct Layout per Cluster & Key Screen
class AurexDesktopScreen extends StatefulWidget {
  final int screenNum; // 1..100
  final ValueChanged<String>? onNavigate;

  const AurexDesktopScreen({
    super.key,
    required this.screenNum,
    this.onNavigate,
  });

  @override
  State<AurexDesktopScreen> createState() => _AurexDesktopScreenState();
}

class _AurexDesktopScreenState extends State<AurexDesktopScreen> {
  int _tf = 3;
  int _side = 0;
  double _qty = 10;
  double _spendCap = 4500;
  bool _frozen = false;

  @override
  Widget build(BuildContext context) {
    final n = widget.screenNum;
    final meta = AurexMockData.screenCatalog[(n - 1).clamp(0, 99)];
    final isDark = n == 12 ? false : Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AurexColors.darkCanvas : AurexColors.lightCanvas;
    final surface = isDark ? AurexColors.darkSurface : AurexColors.lightSurface;
    final elevated = isDark ? AurexColors.darkElevated : AurexColors.lightElevated;
    final border = isDark ? AurexColors.darkBorder : AurexColors.lightBorder;
    final text = isDark ? AurexColors.darkText : AurexColors.lightText;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;
    final themeCtrl = AurexThemeScope.of(context);
    final activeClusterIdx = (n - 1) ~/ 10;

    return Container(
      width: 1440,
      height: 900,
      color: bg,
      child: Row(
        children: [
          // Persistent Left Navigation Sidebar
          Container(
            width: 248,
            decoration: BoxDecoration(
              color: surface,
              border: Border(right: BorderSide(color: border)),
            ),
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        gradient: AurexColors.balanceMeshGradient,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.auto_awesome, color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Aurex', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 17)),
                        Text('Bank & Trade OS', style: TextStyle(color: muted, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Expanded(
                  child: ListView.builder(
                    itemCount: AurexMockData.clusters.length,
                    itemBuilder: (context, i) {
                      final active = i == activeClusterIdx;
                      final targetId = (i * 10 + 1).toString().padLeft(3, '0');
                      return GestureDetector(
                        onTap: () => widget.onNavigate?.call('/D$targetId'),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: active ? AurexColors.primary.withValues(alpha: 0.14) : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                            border: active ? Border.all(color: AurexColors.primary.withValues(alpha: 0.35)) : null,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: active ? AurexColors.primary : muted.withValues(alpha: 0.5),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  AurexMockData.clusters[i],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: active ? (isDark ? Colors.white : AurexColors.primaryLight) : muted,
                                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: elevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: border),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: AurexColors.primary,
                        child: Text('AM', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(AurexMockData.userName, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 12)),
                            Text('Aurex Black • SF', style: TextStyle(color: muted, fontSize: 10)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Main Widescreen Workspace
          Expanded(
            child: Column(
              children: [
                Container(
                  height: 68,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: surface,
                    border: Border(bottom: BorderSide(color: border)),
                  ),
                  child: Row(
                    children: [
                      AurexStatusPill(label: 'D${meta[0]}', color: AurexColors.primary, filled: true),
                      const SizedBox(width: 12),
                      Text(meta[1], style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 18)),
                      const SizedBox(width: 10),
                      Text('•  ${meta[2]}', style: TextStyle(color: muted, fontSize: 13)),
                      const Spacer(),
                      Container(
                        width: 240,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: elevated,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: border),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search, color: muted, size: 15),
                            const SizedBox(width: 8),
                            Text('Search NVDA, AMZN, ⌘K', style: TextStyle(color: muted, fontSize: 12)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      const AurexStatusPill(label: 'LIVE NASDAQ', color: AurexColors.emerald),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () => themeCtrl.toggle(),
                        icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, color: text, size: 20),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: _buildDistinctBody(n, meta, isDark, surface, elevated, border, text, muted),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDistinctBody(
    int n,
    List<String> meta,
    bool isDark,
    Color surface,
    Color elevated,
    Color border,
    Color text,
    Color muted,
  ) {
    // 1. D001-D004: Atmospheric Mesh Splash Split
    if (n <= 4) {
      return Row(
        children: [
          Expanded(
            flex: 6,
            child: Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                gradient: AurexColors.splashGlowGradient,
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AurexStatusPill(label: 'INSTITUTIONAL GRADE', color: Colors.white24, filled: true),
                  Spacer(),
                  Text('TRACK EVERY\nPOSITION\nIN REAL TIME',
                      style: TextStyle(color: Colors.white, fontSize: 54, fontWeight: FontWeight.w800, height: 1.05, letterSpacing: -1.5)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 5,
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Welcome to Aurex', style: TextStyle(color: text, fontSize: 28, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  Text('Zero-commission US equities, 4.85% APY cash sweep, and 5.12% T-Bills in one terminal.', style: TextStyle(color: muted, fontSize: 14)),
                  const SizedBox(height: 28),
                  _kvRow('Coverage', 'SIPC \$500K + FDIC \$2.5M', text, muted, elevated),
                  const SizedBox(height: 12),
                  _kvRow('Execution', 'Direct NBBO Routing (0ms)', text, muted, elevated),
                  const SizedBox(height: 28),
                  Container(
                    width: double.infinity,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AurexColors.primary, borderRadius: BorderRadius.circular(14)),
                    child: const Text('Get Started', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // 2. D005: Sign In (Passkey/FaceID) vs D006-D010: Create Account Registration
    if (n == 5) {
      return Center(
        child: SizedBox(
          width: 780,
          child: AurexBentoCard(
            color: surface,
            padding: const EdgeInsets.all(36),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Welcome Back — Sign In', style: TextStyle(color: text, fontSize: 26, fontWeight: FontWeight.w800)),
                    const AurexStatusPill(label: 'FIDO2 + FACEID', color: AurexColors.emerald),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Sign in with your hardware passkey or 6-digit authenticator code.', style: TextStyle(color: muted, fontSize: 13)),
                const SizedBox(height: 24),
                _kvRow('Account Email', 'alex.morgan@aurex.finance', text, muted, elevated),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: ['4', '8', '2', '9', '1', '7'].map((d) => Container(
                    width: 96,
                    height: 70,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: elevated, borderRadius: BorderRadius.circular(16), border: Border.all(color: AurexColors.primary.withValues(alpha: 0.5))),
                    child: Text(d, style: TextStyle(color: text, fontSize: 26, fontWeight: FontWeight.w800)),
                  )).toList(),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AurexColors.primary, borderRadius: BorderRadius.circular(14)),
                  child: const Text('Sign In with Passkey', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (n <= 10) {
      return Center(
        child: SizedBox(
          width: 820,
          child: AurexBentoCard(
            color: surface,
            padding: const EdgeInsets.all(36),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Create Your Aurex Account', style: TextStyle(color: text, fontSize: 26, fontWeight: FontWeight.w800)),
                    const AurexStatusPill(label: 'STEP 01 • REGISTRATION', color: AurexColors.cyan),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Open a US Checking (4.85% APY) + Zero-Fee Equity Trading account in 2 minutes.', style: TextStyle(color: muted, fontSize: 13)),
                const SizedBox(height: 22),
                _kvRow('Full Legal Name', 'Sarah Jenkins', text, muted, elevated),
                const SizedBox(height: 10),
                _kvRow('Email Address', 'sarah.jenkins@austin.io', text, muted, elevated),
                const SizedBox(height: 10),
                _kvRow('US State & Referral Code', 'Texas (TX)  •  AUREX100 (\$100 NVDA Bonus)', text, muted, elevated),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AurexColors.cyan, borderRadius: BorderRadius.circular(14)),
                  child: const Text('Create Free Account & Link Bank', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: 14)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // 3. D011-D020: Account Balance Overview (D012 = Light Mode Porcelain)
    if (n <= 20) {
      return Row(
        children: [
          Expanded(
            flex: 6,
            child: Column(
              children: [
                Container(
                  height: 230,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(gradient: AurexColors.balanceMeshGradient, borderRadius: BorderRadius.circular(26)),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total Account Balance', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600)),
                      Spacer(),
                      Text('\$12,467.80', style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w800, letterSpacing: -1.5)),
                      SizedBox(height: 6),
                      Text('▲ 17% (\$2,118.63) • 4.85% APY High-Yield Sweep', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: AurexBentoCard(
                    color: surface,
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Top Equity Holdings', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 16)),
                        const SizedBox(height: 14),
                        ...AurexMockData.assets.take(4).map((a) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _kvRow('${a.ticker} • ${a.name}', '${a.price} (${a.changePct})', text, muted, elevated),
                        )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: 5,
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recent Banking & Transfers', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 17)),
                  const SizedBox(height: 18),
                  ...AurexMockData.transactions.map((tx) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _kvRow('${tx['title']} (${tx['cat']})', tx['amt']!, text, muted, elevated),
                  )),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // 4. D021-D030: Virtual & Metal Cards Studio
    if (n <= 30) {
      return Row(
        children: [
          Expanded(
            flex: 6,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 220,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFF1F2437), Color(0xFF0A0B10)]),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('AUREX OBSIDIAN METAL', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w800, letterSpacing: 1)),
                            Spacer(),
                            Text('4532  ••••  ••••  8824', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: 2)),
                            SizedBox(height: 10),
                            Text('2% NVDA Stock-Back • Zero FX Fee', style: TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700, fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Container(
                        height: 220,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(gradient: AurexColors.balanceMeshGradient, borderRadius: BorderRadius.circular(24)),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('AUREX ROSE VIRTUAL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1)),
                            Spacer(),
                            Text('4916  ••••  ••••  3109', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: 2)),
                            SizedBox(height: 10),
                            Text('Disposable Burner • Auto-Rotates CVV', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: AurexBentoCard(
                    color: surface,
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Card Spend Velocity & Limits', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 16)),
                        const SizedBox(height: 16),
                        const Expanded(child: AurexSparkline(points: [420, 680, 510, 940, 1210, 890, 1450], color: AurexColors.primary, height: 180)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: 4,
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Card Security Controls', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 18)),
                  const SizedBox(height: 20),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Freeze Metal Card', style: TextStyle(color: text, fontWeight: FontWeight.w600)),
                    value: _frozen,
                    activeThumbColor: AurexColors.primary,
                    onChanged: (v) => setState(() => _frozen = v),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Daily POS Limit', style: TextStyle(color: muted)),
                      Text('\$${_spendCap.round()}', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 18)),
                    ],
                  ),
                  Slider(value: _spendCap, min: 500, max: 15000, activeColor: AurexColors.cyan, onChanged: (v) => setState(() => _spendCap = v)),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // 5. D031-D034: AMZN Cyan-Emerald Candlestick Terminal
    if (n <= 34) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(gradient: AurexColors.assetCyanGradient, borderRadius: BorderRadius.circular(24)),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('AMZN • Amazon.com, Inc.', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                    SizedBox(height: 6),
                    Text('\$449.04   ▲ +3.05%', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
                  ],
                ),
                Row(
                  children: [
                    AurexStatusPill(label: 'Cap \$242B', color: Colors.black26, filled: true),
                    SizedBox(width: 8),
                    AurexStatusPill(label: 'P/E 28.1', color: Colors.black26, filled: true),
                    SizedBox(width: 8),
                    AurexStatusPill(label: 'Vol 28.5M', color: Colors.black26, filled: true),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('AMZN Live Candlestick Chart', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 16)),
                      Row(
                        children: ['1D', '1W', '1M', '6M', '1Y'].asMap().entries.map((e) {
                          final sel = _tf == e.key;
                          return GestureDetector(
                            onTap: () => setState(() => _tf = e.key),
                            child: Container(
                              margin: const EdgeInsets.only(left: 6),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(color: sel ? AurexColors.primary : elevated, borderRadius: BorderRadius.circular(8)),
                              child: Text(e.value, style: TextStyle(color: sel ? Colors.white : muted, fontWeight: FontWeight.w700, fontSize: 11)),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(child: AurexCandlestickChart(height: 360, seed: n * 5 + _tf)),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // 6. D035-D040: Level-2 Order Book & Options Chain
    if (n <= 40) {
      return Row(
        children: [
          Expanded(
            flex: 6,
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('NVDA Level-2 Order Book Depth', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 8,
                      itemBuilder: (context, i) {
                        final bid = (138.60 - i * 0.05).toStringAsFixed(2);
                        final ask = (138.65 + i * 0.05).toStringAsFixed(2);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AurexColors.emerald.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(10)), child: Text('BID \$$bid  •  ${420 - i * 35} sh', style: const TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700, fontSize: 12)))),
                              const SizedBox(width: 12),
                              Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AurexColors.primary.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(10)), child: Text('ASK \$$ask  •  ${380 - i * 28} sh', style: const TextStyle(color: AurexColors.primary, fontWeight: FontWeight.w700, fontSize: 12)))),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: 4,
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Instant Order Ticket', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 16),
                  Row(
                    children: ['Buy', 'Sell'].asMap().entries.map((e) {
                      final sel = _side == e.key;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _side = e.key),
                          child: Container(
                            margin: EdgeInsets.only(right: e.key == 0 ? 6 : 0),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(color: sel ? (e.key == 0 ? AurexColors.emerald : AurexColors.primary) : elevated, borderRadius: BorderRadius.circular(12)),
                            alignment: Alignment.center,
                            child: Text(e.value, style: TextStyle(color: sel ? Colors.white : muted, fontWeight: FontWeight.w700)),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  Text('Shares: ${_qty.toInt()} NVDA  (\$${(_qty * 138.60).toStringAsFixed(2)})', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 15)),
                  Slider(value: _qty, min: 1, max: 50, activeColor: AurexColors.primary, onChanged: (v) => setState(() => _qty = v)),
                  const Spacer(),
                  Container(
                    width: double.infinity,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AurexColors.emerald, borderRadius: BorderRadius.circular(14)),
                    child: const Text('Submit Market Order', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // 7. D041-D050: Portfolio Allocation Ring + Alpha Benchmark
    if (n <= 50) {
      return Row(
        children: [
          Expanded(
            flex: 5,
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Portfolio Allocation', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 24),
                  const Center(child: AurexAllocationRing(size: 220, centerLabel: '\$148.9K', centerSub: 'Total Wealth')),
                  const Spacer(),
                  _kvRow('US Equities (NVDA, AMZN)', '42%  •  \$62,546', text, muted, elevated),
                  const SizedBox(height: 10),
                  _kvRow('Tech ETFs (QQQ, VOO)', '28%  •  \$41,697', text, muted, elevated),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            flex: 6,
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Alpha vs S&P 500 (SPY)', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 18)),
                      const AurexStatusPill(label: '+18.4% YTD', color: AurexColors.emerald),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Expanded(child: AurexSparkline(points: [100, 108, 105, 114, 121, 119, 130, 138, 149], color: AurexColors.emerald, height: 340)),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // 8. D051-D060: Crypto Vault & 5.12% US Treasury Ladder
    if (n <= 60) {
      return Column(
        children: [
          AurexBentoCard(
            gradient: AurexColors.assetCyanGradient,
            padding: const EdgeInsets.all(28),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Crypto Cold Vault & US Treasury Ladder', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    SizedBox(height: 6),
                    Text('\$42,610.00  •  5.12% APY T-Bills', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
                  ],
                ),
                AurexStatusPill(label: 'HARDWARE CUSTODY', color: Colors.black26, filled: true),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
              childAspectRatio: 2.3,
              children: [
                _assetCard('Bitcoin (BTC)', '\$96,420.00', '+3.84%', AurexColors.amber, surface, text),
                _assetCard('Ethereum (ETH)', '\$3,680.50', '+2.14%', AurexColors.violet, surface, text),
                _assetCard('6-Month US T-Bill', '5.12% APY', 'US Gov Backed', AurexColors.emerald, surface, text),
                _assetCard('Solana (SOL)', '\$218.90', '+5.42%', AurexColors.cyan, surface, text),
              ],
            ),
          ),
        ],
      );
    }

    // 9. D061-D070: Monthly Cashflow & Budget Envelopes
    if (n <= 70) {
      final cats = [
        ('Housing & Rent', 0.72, '\$2,400 / \$3,000', AurexColors.primary),
        ('Whole Foods & Dining', 0.54, '\$648 / \$1,200', AurexColors.cyan),
        ('Cloud & SaaS Tools', 0.35, '\$140 / \$400', AurexColors.violet),
        ('Auto-Invest Round-Ups', 0.88, '\$880 / \$1,000', AurexColors.emerald),
      ];
      return AurexBentoCard(
        color: surface,
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Zero-Based Monthly Budget Envelopes', style: TextStyle(color: text, fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 24),
            ...cats.map((c) => Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(c.$1, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 15)),
                    Text(c.$3, style: TextStyle(color: muted, fontWeight: FontWeight.w600)),
                  ]),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(value: c.$2, minHeight: 14, backgroundColor: c.$4.withValues(alpha: 0.15), valueColor: AlwaysStoppedAnimation(c.$4)),
                  ),
                ],
              ),
            )),
          ],
        ),
      );
    }

    // 10. D071-D080: Aurex AI Copilot Conversational Terminal
    if (n <= 80) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(gradient: AurexColors.balanceMeshGradient, borderRadius: BorderRadius.circular(24)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [Icon(Icons.auto_awesome, color: Colors.white), SizedBox(width: 10), Text('Aurex Quant AI Copilot', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800))]),
                SizedBox(height: 12),
                Text('“Sweeping \$8,200 idle cash into 6-month US T-Bills (5.12% APY) generates +\$419/yr risk-free yield while keeping your \$2,500 checking buffer intact.”',
                    style: TextStyle(color: Colors.white, fontSize: 16, height: 1.45)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Row(
              children: [
                Expanded(child: _assetCard('AI Cash-Sweep', '+\$419 / yr', 'Auto-Sweep Ready', AurexColors.emerald, surface, text)),
                const SizedBox(width: 18),
                Expanded(child: _assetCard('Stress-Test (-20%)', '-\$18,400 VaR', 'Hedged via T-Bills', AurexColors.cyan, surface, text)),
              ],
            ),
          ),
        ],
      );
    }

    // 11. D081-D099: IRS 1099-B Tax Center & 792 Credit Score
    if (n <= 99) {
      return Row(
        children: [
          Expanded(
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('VantageScore 3.0 Credit Monitor', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 24),
                  const Center(child: AurexAllocationRing(size: 200, centerLabel: '792', centerSub: 'Excellent')),
                  const Spacer(),
                  _kvRow('Credit Utilization', '4.2% (\$1,240 / \$29,500)', text, muted, elevated),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: AurexBentoCard(
              color: surface,
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('US IRS Tax Center (2026)', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 20),
                  _kvRow('Form 1099-B Consolidated', 'Ready • Download PDF', text, muted, elevated),
                  const SizedBox(height: 12),
                  _kvRow('Form 1099-DIV Dividends', '\$1,420.80 Total', text, muted, elevated),
                  const SizedBox(height: 12),
                  _kvRow('Form 1099-INT T-Bills', '\$2,180.15 Total', text, muted, elevated),
                  const SizedBox(height: 12),
                  _kvRow('Portfolio SBLOC Credit', '5.9% APR • \$35,000 Limit', text, muted, elevated),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // 12. D100: Design Token Specimen Showcase
    return AurexBentoCard(
      color: surface,
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Aurex Design System — Crimson Pulse Obsidian Tokens', style: TextStyle(color: text, fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Dark Default (#07080D) • Light Mode (#F6F7FB) • Plus Jakarta Sans + JetBrains Mono', style: TextStyle(color: muted, fontSize: 14)),
          const SizedBox(height: 28),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
              childAspectRatio: 2.2,
              children: [
                _swatchCard('Dark Canvas', '#07080D', AurexColors.darkCanvas),
                _swatchCard('Primary Pulse', '#FF2A6D', AurexColors.primary),
                _swatchCard('Terminal Cyan', '#00D2FF', AurexColors.cyan),
                _swatchCard('Bullish Emerald', '#00E599', AurexColors.emerald),
                _swatchCard('Mesh Violet', '#6C4DFF', AurexColors.violet),
                _swatchCard('Porcelain Light', '#F6F7FB', AurexColors.lightCanvas),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _assetCard(String title, String val, String sub, Color c, Color surface, Color text) {
    return AurexBentoCard(
      color: surface,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(color: text, fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(val, style: TextStyle(color: c, fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(sub, style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _swatchCard(String name, String hex, Color c) {
    final light = c.computeLuminance() > 0.5;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(name, style: TextStyle(color: light ? Colors.black : Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
          Text(hex, style: TextStyle(color: light ? Colors.black54 : Colors.white70, fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _kvRow(String k, String v, Color text, Color muted, Color elevated) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: elevated, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(k, style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600)),
          Text(v, style: TextStyle(color: text, fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
