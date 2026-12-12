import 'package:flutter/material.dart';
import '../data/aurex_mock_data.dart';
import '../theme/aurex_theme.dart';
import '../widgets/aurex_components.dart';

/// Batch 2 (Screens 026–050): Cards Rewards, Trading Terminal, Portfolio & Wealth.
class AurexBatch2Screen extends StatefulWidget {
  final int screenNum; // 26..50
  final ValueChanged<String>? onNavigate;
  const AurexBatch2Screen({super.key, required this.screenNum, this.onNavigate});

  @override
  State<AurexBatch2Screen> createState() => _AurexBatch2ScreenState();
}

class _AurexBatch2ScreenState extends State<AurexBatch2Screen> {
  int _tfIndex = 3;
  int _orderSide = 0;
  double _qty = 8;
  int _selectedTicker = 1;

  @override
  Widget build(BuildContext context) {
    final n = widget.screenNum;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? AurexColors.darkText : AurexColors.lightText;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;

    if (n == 31) return _amznTerminal(text, muted);
    if (n <= 30) return _cardsSubFlow(n, text, muted);
    if (n <= 40) return _tradingSubFlow(n, text, muted);
    return _portfolioSubFlow(n, text, muted);
  }

  Widget _cardsSubFlow(int n, Color text, Color muted) {
    final titles = {
      26: ('2% Stock-Back Rewards', '\$412.80 NVDA Earned', [18, 34, 49, 62, 88], ['Aug', 'Sep', 'Oct', 'Nov', 'Dec']),
      27: ('Recurring SaaS Detector', '\$184.00 / mo Active', [45, 29, 68, 22, 20], ['AWS', 'Figma', 'Adobe', 'iCloud', 'X']),
      28: ('Dispute & Chargeback', '\$219.50 Provisional Credit', [100, 100, 75, 40, 10], ['Claim', 'Review', 'Bank', 'Win', 'Done']),
      29: ('Travel Mode & FX', '0.00% Foreign Fee Saved', [24, 52, 61, 44, 79], ['UK', 'FR', 'JP', 'CA', 'DE']),
      30: ('Metal Card Engraving', 'Obsidian Titanium • 18g', [90, 80, 95, 85, 100], ['Front', 'Back', 'Chip', 'NFC', 'Ship']),
    };
    final d = titles[n]!;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AurexStatusPill(label: 'CARD MODULE 0$n', color: AurexColors.primary),
          const SizedBox(height: 10),
          Text(d.$1, style: TextStyle(color: text, fontSize: 21, fontWeight: FontWeight.w800)),
          Text(d.$2, style: const TextStyle(color: AurexColors.emerald, fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 18),
          AurexBentoCard(child: AurexBarChart(values: d.$3.map((e) => e.toDouble()).toList(), labels: d.$4, color: AurexColors.primary, height: 150)),
          const SizedBox(height: 14),
          AurexBentoCard(child: Text(AurexMockData.screenCatalog[n - 1][3], style: TextStyle(color: muted, fontSize: 13))),
        ]),
      ),
    );
  }

  Widget _amznTerminal(Color text, Color muted) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final timeframes = ['1D', '1W', '1M', '6M', '1Y'];
    final asset = AurexMockData.assets[_selectedTicker];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(gradient: AurexColors.assetCyanGradient, borderRadius: BorderRadius.circular(26)),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                GestureDetector(onTap: () => widget.onNavigate?.call('/011'), child: Container(width: 34, height: 34, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle), child: const Icon(Icons.arrow_back, color: Colors.white, size: 18))),
                Column(children: [Text(asset.ticker, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)), Text(asset.name, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 10))]),
                GestureDetector(onTap: () => setState(() => _selectedTicker = (_selectedTicker + 1) % AurexMockData.assets.length), child: Container(width: 34, height: 34, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle), child: const Icon(Icons.swap_horiz, color: Colors.white, size: 18))),
              ]),
              const SizedBox(height: 16),
              Text(asset.price, style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1)),
              const SizedBox(height: 4),
              Text('▲ ${asset.changePct}', style: TextStyle(color: Colors.white.withValues(alpha: 0.92), fontSize: 12, fontWeight: FontWeight.w700)),
            ]),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(timeframes.length, (i) {
              final sel = _tfIndex == i;
              return GestureDetector(
                onTap: () => setState(() => _tfIndex = i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(color: sel ? (isDark ? Colors.white : AurexColors.lightText) : Colors.transparent, borderRadius: BorderRadius.circular(10)),
                  child: Text(timeframes[i], style: TextStyle(color: sel ? (isDark ? AurexColors.darkCanvas : Colors.white) : muted, fontWeight: FontWeight.w700, fontSize: 12)),
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          Expanded(child: Center(child: AurexCandlestickChart(height: 180, seed: 40 + _tfIndex + _selectedTicker))),
          Row(children: [
            _statPill(asset.marketCap, 'Market Cap', text, muted),
            const SizedBox(width: 8),
            _statPill(asset.peRatio, 'P/E Ratio', text, muted),
            const SizedBox(width: 8),
            _statPill(asset.volume, 'Volume', text, muted),
          ]),
          const SizedBox(height: 10),
          AurexBottomNav(activeIndex: 2, onTap: (idx) => widget.onNavigate?.call(['/011', '/021', '/031', '/041', '/091'][idx])),
        ]),
      ),
    );
  }

  Widget _statPill(String val, String label, Color text, Color muted) => Expanded(
        child: AurexBentoCard(padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8), radius: 16, child: Column(children: [Text(val, style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 14)), const SizedBox(height: 2), Text(label, style: TextStyle(color: muted, fontSize: 10))])),
      );

  Widget _tradingSubFlow(int n, Color text, Color muted) {
    final meta = AurexMockData.screenCatalog[n - 1];
    if (n == 32) {
      final sectors = [('AI & Semis', '+3.4%', AurexColors.emerald), ('Cloud SaaS', '+1.9%', AurexColors.cyan), ('US Energy', '-0.8%', AurexColors.crimson), ('FinTech', '+2.1%', AurexColors.violet)];
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(meta[1], style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: sectors.map((s) => AurexBentoCard(color: s.$3.withValues(alpha: 0.16), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(s.$1, style: TextStyle(color: text, fontWeight: FontWeight.w700)), const SizedBox(height: 6), Text(s.$2, style: TextStyle(color: s.$3, fontSize: 22, fontWeight: FontWeight.w800))]))).toList(),
              ),
            ),
          ]),
        ),
      );
    }
    if (n == 34) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('NVDA Level-2 Order Book', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.builder(
                itemCount: 7,
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(children: [
                    Expanded(child: AurexBentoCard(color: AurexColors.emerald.withValues(alpha: 0.14), padding: const EdgeInsets.all(10), child: Text('BID \$${(138.60 - i * 0.05).toStringAsFixed(2)} • ${420 - i * 30}sh', style: const TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700, fontSize: 11)))),
                    const SizedBox(width: 8),
                    Expanded(child: AurexBentoCard(color: AurexColors.primary.withValues(alpha: 0.14), padding: const EdgeInsets.all(10), child: Text('ASK \$${(138.65 + i * 0.05).toStringAsFixed(2)} • ${390 - i * 25}sh', style: const TextStyle(color: AurexColors.primary, fontWeight: FontWeight.w700, fontSize: 11)))),
                  ]),
                ),
              ),
            ),
          ]),
        ),
      );
    }
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), const AurexStatusPill(label: 'NASDAQ LIVE', color: AurexColors.cyan)]),
          Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
          const SizedBox(height: 14),
          Row(children: ['Buy', 'Sell'].asMap().entries.map((e) => Expanded(child: GestureDetector(onTap: () => setState(() => _orderSide = e.key), child: Container(margin: EdgeInsets.only(right: e.key == 0 ? 8 : 0), padding: const EdgeInsets.symmetric(vertical: 11), decoration: BoxDecoration(color: _orderSide == e.key ? (e.key == 0 ? AurexColors.emerald : AurexColors.primary) : Colors.transparent, borderRadius: BorderRadius.circular(12), border: Border.all(color: AurexColors.darkBorder)), alignment: Alignment.center, child: Text(e.value, style: TextStyle(color: _orderSide == e.key ? Colors.white : muted, fontWeight: FontWeight.w700)))))).toList()),
          const SizedBox(height: 14),
          AurexBentoCard(child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Qty: ${_qty.toInt()} AAPL', style: TextStyle(color: text, fontWeight: FontWeight.w700)), Text('\$${(_qty * 234.18).toStringAsFixed(2)}', style: const TextStyle(color: AurexColors.cyan, fontWeight: FontWeight.w800))]),
            Slider(value: _qty, min: 1, max: 50, activeColor: AurexColors.primary, onChanged: (v) => setState(() => _qty = v)),
            AurexCandlestickChart(height: 140, seed: n * 7),
          ])),
        ]),
      ),
    );
  }

  Widget _portfolioSubFlow(int n, Color text, Color muted) {
    final meta = AurexMockData.screenCatalog[n - 1];
    if (n == 43) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Dividend & DRIP Calendar', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const Text('\$1,420.80 Projected Annual Income', style: TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            const AurexBentoCard(child: AurexBarChart(values: [95, 140, 110, 185, 220], labels: ['Aug', 'Sep', 'Oct', 'Nov', 'Dec'], color: AurexColors.cyan, height: 150)),
          ]),
        ),
      );
    }
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), const AurexStatusPill(label: '+18.4% YTD', color: AurexColors.emerald)]),
          Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
          const SizedBox(height: 16),
          const AurexBentoCard(child: Row(children: [AurexAllocationRing(size: 112, centerLabel: '\$148.9K', centerSub: 'Net Worth'), SizedBox(width: 14), Expanded(child: Text('42% US Equities\n28% Tech ETFs\n18% US T-Bills\n12% Crypto Vault', style: TextStyle(fontSize: 12.5, height: 1.5, fontWeight: FontWeight.w600)))])),
          const SizedBox(height: 12),
          AurexBentoCard(child: AurexSparkline(points: [100, 104 + (n % 5).toDouble(), 109, 116, 122, 128, 134], color: AurexColors.emerald, height: 90)),
        ]),
      ),
    );
  }
}
