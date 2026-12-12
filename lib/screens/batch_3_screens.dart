import 'package:flutter/material.dart';
import '../data/aurex_mock_data.dart';
import '../theme/aurex_theme.dart';
import '../widgets/aurex_components.dart';

/// Batch 3 (Screens 051–075): Crypto & Treasury, Cashflow & Budgets, AI Copilot.
class AurexBatch3Screen extends StatefulWidget {
  final int screenNum; // 51..75
  final ValueChanged<String>? onNavigate;
  const AurexBatch3Screen({super.key, required this.screenNum, this.onNavigate});

  @override
  State<AurexBatch3Screen> createState() => _AurexBatch3ScreenState();
}

class _AurexBatch3ScreenState extends State<AurexBatch3Screen> {
  bool _autoSweep = true;
  double _swapAmount = 1.5;

  @override
  Widget build(BuildContext context) {
    final n = widget.screenNum;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? AurexColors.darkText : AurexColors.lightText;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;
    final meta = AurexMockData.screenCatalog[n - 1];

    if (n <= 60) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), const AurexStatusPill(label: '5.12% T-BILLS', color: AurexColors.emerald)]),
            Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
            const SizedBox(height: 14),
            if (n == 52)
              AurexBentoCard(child: Column(children: [
                Text('Swap ${_swapAmount.toStringAsFixed(2)} ETH → \$${(_swapAmount * 3680.5).toStringAsFixed(0)} USDC', style: TextStyle(color: text, fontWeight: FontWeight.w800)),
                Slider(value: _swapAmount, min: 0.1, max: 5.0, activeColor: AurexColors.cyan, onChanged: (v) => setState(() => _swapAmount = v)),
              ]))
            else
              AurexBentoCard(gradient: AurexColors.assetCyanGradient, child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Custody & Treasury Yield', style: TextStyle(color: Colors.white70, fontSize: 12)), SizedBox(height: 6), Text('\$42,610.00', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)), SizedBox(height: 4), Text('BTC \$96,420 • ETH \$3,680 • 5.12% T-Bill', style: TextStyle(color: Colors.white, fontSize: 11))])),
            const SizedBox(height: 14),
            Expanded(
              child: ListView(children: [
                _rowCard('Bitcoin (BTC)', '\$96,420.00', '+3.84%', AurexColors.amber, text),
                const SizedBox(height: 8),
                _rowCard('Ethereum (ETH)', '\$3,680.50', '+2.14%', AurexColors.violet, text),
                const SizedBox(height: 8),
                _rowCard('6-Month US T-Bill', '5.12% APY', 'State Tax Exempt', AurexColors.emerald, text),
              ]),
            ),
          ]),
        ),
      );
    }

    if (n <= 70) {
      final cats = [
        ('Housing & Rent', 0.72, '\$2,400 / \$3,000', AurexColors.primary),
        ('Whole Foods & Dining', 0.54, '\$648 / \$1,200', AurexColors.cyan),
        ('Cloud & SaaS', 0.35, '\$140 / \$400', AurexColors.violet),
        ('Auto-Invest Round-Ups', 0.88, '\$880 / \$1,000', AurexColors.emerald),
      ];
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), const AurexStatusPill(label: '+\$3,420 NET', color: AurexColors.emerald)]),
            Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
            const SizedBox(height: 14),
            const AurexBentoCard(child: AurexBarChart(values: [3200, 3450, 3100, 3890, 4420], labels: ['Aug', 'Sep', 'Oct', 'Nov', 'Dec'], color: AurexColors.cyan, height: 110)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: cats.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final c = cats[i];
                  return AurexBentoCard(
                    padding: const EdgeInsets.all(13),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(c.$1, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13)), Text(c.$3, style: TextStyle(color: muted, fontSize: 11))]),
                      const SizedBox(height: 8),
                      ClipRRect(borderRadius: BorderRadius.circular(999), child: LinearProgressIndicator(value: c.$2, minHeight: 7, backgroundColor: c.$4.withValues(alpha: 0.15), valueColor: AlwaysStoppedAnimation(c.$4))),
                    ]),
                  );
                },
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
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), const AurexStatusPill(label: 'QUANT AI', color: AurexColors.violet)]),
          Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
          const SizedBox(height: 14),
          const AurexBentoCard(gradient: AurexColors.balanceMeshGradient, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Icon(Icons.auto_awesome, color: Colors.white, size: 18), SizedBox(width: 8), Text('Aurex Copilot Insight', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800))]), SizedBox(height: 8), Text('Sweeping \$8,200 idle checking cash into 6-month US T-Bills (5.12% APY) adds +\$419/yr risk-free yield.', style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4))])),
          const SizedBox(height: 12),
          AurexBentoCard(child: SwitchListTile(contentPadding: EdgeInsets.zero, title: Text('Auto-Sweep Idle Cash', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 14)), subtitle: Text('Keep \$2,500 buffer, sweep excess', style: TextStyle(color: muted, fontSize: 11)), value: _autoSweep, activeThumbColor: AurexColors.emerald, onChanged: (v) => setState(() => _autoSweep = v))),
          const SizedBox(height: 10),
          AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Suggested Prompts', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 12)), const SizedBox(height: 8), const Text('• Compare NVDA vs AMZN P/E & Cash Flow\n• Run -20% Recession Stress Test\n• Harvest \$1,200 Tax Losses Before Dec 31', style: TextStyle(color: AurexColors.cyan, fontSize: 12, height: 1.5))])),
          const Spacer(),
          AurexBentoCard(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), child: Row(children: [Expanded(child: Text('Ask Aurex AI anything...', style: TextStyle(color: muted, fontSize: 12))), Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: AurexColors.primary, shape: BoxShape.circle), child: const Icon(Icons.arrow_upward, color: Colors.white, size: 16))])),
        ]),
      ),
    );
  }

  Widget _rowCard(String title, String val, String sub, Color c, Color text) => AurexBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13)), Text(sub, style: TextStyle(color: c, fontSize: 11, fontWeight: FontWeight.w600))]),
          Text(val, style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 13)),
        ]),
      );
}
