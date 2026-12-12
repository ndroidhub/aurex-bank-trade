import 'package:flutter/material.dart';
import '../data/aurex_mock_data.dart';
import '../theme/aurex_theme.dart';
import '../widgets/aurex_components.dart';

/// Batch 4 (Screens 076–100): Quant Signals, Credit/Tax 1099-B, Settings & Design Specimen.
class AurexBatch4Screen extends StatefulWidget {
  final int screenNum; // 76..100
  final ValueChanged<String>? onNavigate;
  const AurexBatch4Screen({super.key, required this.screenNum, this.onNavigate});

  @override
  State<AurexBatch4Screen> createState() => _AurexBatch4ScreenState();
}

class _AurexBatch4ScreenState extends State<AurexBatch4Screen> {
  double _creditAmount = 15000;
  int _selectedPlan = 1;

  @override
  Widget build(BuildContext context) {
    final n = widget.screenNum;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? AurexColors.darkText : AurexColors.lightText;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;
    final meta = AurexMockData.screenCatalog[n - 1];
    final themeCtrl = AurexThemeScope.of(context);

    if (n <= 80) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), const AurexStatusPill(label: 'SIMULATOR', color: AurexColors.cyan)]),
            Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
            const SizedBox(height: 16),
            const AurexBentoCard(child: AurexBarChart(values: [148, 132, 119, 141, 162], labels: ['Base', '-10%', '-20%', '+Rates', 'Bull'], color: AurexColors.primary, height: 140)),
            const SizedBox(height: 14),
            AurexBentoCard(child: Text('Hedged with 18% US T-Bills (5.12%) • Max Drawdown: -11.4%', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13))),
          ]),
        ),
      );
    }

    if (n <= 90) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), const AurexStatusPill(label: 'SCORE 792', color: AurexColors.emerald)]),
            Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
            const SizedBox(height: 14),
            AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('SBLOC Credit (5.9% APR)', style: TextStyle(color: muted, fontSize: 12)), Text('\$${_creditAmount.round()}', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 18))]),
              Slider(value: _creditAmount, min: 2000, max: 75000, activeColor: AurexColors.cyan, onChanged: (v) => setState(() => _creditAmount = v)),
              Text('Monthly Interest: \$${(_creditAmount * 0.059 / 12).toStringAsFixed(2)}', style: const TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700, fontSize: 12)),
            ])),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(children: [
                _docTile('Form 1099-B Consolidated', 'Ready • 2026 Tax Year', AurexColors.primary, text, muted),
                const SizedBox(height: 8),
                _docTile('Form 1099-DIV Dividends', 'Ready • \$1,420.80 Total', AurexColors.cyan, text, muted),
                const SizedBox(height: 8),
                _docTile('Form 1099-INT Treasury Yield', 'Ready • \$2,180.15 Total', AurexColors.emerald, text, muted),
              ]),
            ),
          ]),
        ),
      );
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(meta[1], style: TextStyle(color: text, fontSize: 19, fontWeight: FontWeight.w800))), AurexStatusPill(label: n == 98 ? 'PRO TIER' : (isDark ? 'DARK DEFAULT' : 'LIGHT MODE'), color: AurexColors.primary)]),
          Text(meta[3], style: TextStyle(color: muted, fontSize: 12)),
          const SizedBox(height: 14),
          if (n == 98) ...[
            AurexBentoCard(
              gradient: AurexColors.balanceMeshGradient,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('AUREX BLACK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1)),
                const SizedBox(height: 6),
                const Text('\$14.99 / mo', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text('5.12% T-Bill Sweep • Level-2 Order Book • \$100 NVDA Referral', style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 14),
                Row(children: ['Monthly', 'Annual (-20%)'].asMap().entries.map((e) {
                  final sel = _selectedPlan == e.key;
                  return Expanded(child: GestureDetector(onTap: () => setState(() => _selectedPlan = e.key), child: Container(margin: EdgeInsets.only(right: e.key == 0 ? 8 : 0), padding: const EdgeInsets.symmetric(vertical: 10), decoration: BoxDecoration(color: sel ? Colors.white : Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(999)), alignment: Alignment.center, child: Text(e.value, style: TextStyle(color: sel ? AurexColors.darkCanvas : Colors.white, fontWeight: FontWeight.w700, fontSize: 12)))));
                }).toList()),
              ]),
            ),
            const SizedBox(height: 12),
            AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Included Institutional Perks', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 13)), const SizedBox(height: 8), Text('✓ Unlimited Disposable Virtual Cards\n✓ 0.00% FX & Priority Domestic Wires\n✓ Automated Tax-Loss Harvesting', style: TextStyle(color: muted, fontSize: 12, height: 1.5))])),
            const Spacer(),
            SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AurexColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999))), onPressed: () {}, child: const Text('Upgrade to Aurex Black'))),
          ] else ...[
            AurexBentoCard(child: SwitchListTile(contentPadding: EdgeInsets.zero, title: Text('Dark Mode (Default)', style: TextStyle(color: text, fontWeight: FontWeight.w700)), subtitle: Text('Obsidian #07080D ↔ Porcelain #F6F7FB', style: TextStyle(color: muted, fontSize: 11)), value: isDark, activeThumbColor: AurexColors.primary, onChanged: (_) => themeCtrl.toggle())),
            const SizedBox(height: 12),
            AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Crimson Pulse Obsidian Tokens', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 14)),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 8, children: [
                _swatch('#07080D', AurexColors.darkCanvas),
                _swatch('#11131C', AurexColors.darkSurface),
                _swatch('#FF2A6D', AurexColors.primary),
                _swatch('#00D2FF', AurexColors.cyan),
                _swatch('#00E599', AurexColors.emerald),
                _swatch('#F6F7FB', AurexColors.lightCanvas),
              ]),
            ])),
            const SizedBox(height: 12),
            AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Typography Scale (Plus Jakarta Sans)', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(height: 6),
              Text('Aa \$148,920.00', style: TextStyle(color: text, fontSize: 24, fontWeight: FontWeight.w800)),
              Text('Body 14px • Tabular Numerals • 22px Bento Radius', style: TextStyle(color: muted, fontSize: 11.5)),
            ])),
          ],
        ]),
      ),
    );
  }

  Widget _docTile(String title, String sub, Color c, Color text, Color muted) => AurexBentoCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(children: [Icon(Icons.description_outlined, color: c, size: 20), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13)), Text(sub, style: TextStyle(color: muted, fontSize: 11))])), Icon(Icons.download_rounded, color: muted, size: 18)]),
      );

  Widget _swatch(String hex, Color c) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.withValues(alpha: 0.35))),
        child: Text(hex, style: TextStyle(color: c.computeLuminance() > 0.5 ? Colors.black : Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
      );
}
