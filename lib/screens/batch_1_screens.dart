import 'package:flutter/material.dart';
import '../data/aurex_mock_data.dart';
import '../theme/aurex_theme.dart';
import '../widgets/aurex_components.dart';

/// Batch 1 (Screens 001–025): Every screen has unique function, numbers & layout.
class AurexBatch1Screen extends StatefulWidget {
  final int screenNum; // 1..25
  final ValueChanged<String>? onNavigate;
  const AurexBatch1Screen({super.key, required this.screenNum, this.onNavigate});

  @override
  State<AurexBatch1Screen> createState() => _AurexBatch1ScreenState();
}

class _AurexBatch1ScreenState extends State<AurexBatch1Screen> {
  int _tab = 0;
  int _selectedIdx = 0;
  double _sliderVal = 1250;
  bool _toggleA = true;
  bool _toggleB = false;

  @override
  Widget build(BuildContext context) {
    final n = widget.screenNum;
    final isDark = n == 12 ? false : Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? AurexColors.darkText : AurexColors.lightText;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;
    final elevated = isDark ? AurexColors.darkElevated : AurexColors.lightElevated;
    final meta = AurexMockData.screenCatalog[n - 1];

    switch (n) {
      case 1:
        return _splash();
      case 2:
        return _onboardingCard(text, muted, '02 / 04', 'Dual-Engine Wealth', 'Checking + 4.85% APY Sweep + Live Equities', '\$12,467.80', AurexColors.balanceMeshGradient, Icons.account_balance_rounded, '/003');
      case 3:
        return _onboardingCard(text, muted, '03 / 04', 'Zero-Commission Trades', 'Fractional US Stocks, ETFs & 5.12% T-Bills', '0.00% Fee', AurexColors.assetCyanGradient, Icons.candlestick_chart_rounded, '/004');
      case 4:
        return _onboardingCard(text, muted, '04 / 04', 'FDIC & SIPC Vault', 'Up to \$2.5M swept FDIC + \$500K SIPC coverage', '\$2,500,000', null, Icons.verified_user_rounded, '/005');
      case 5:
        return _auth(text, muted, elevated);
      case 6:
        return _otp2fa(text, muted, isDark);
      case 7:
        return _biometrics(text, muted);
      case 8:
        return _kyc(text, muted);
      case 9:
        return _plaidBanks(text, muted);
      case 10:
        return _riskProfile(text, muted);
      case 11:
      case 12:
        return _balanceOverview(forceLight: n == 12);
      case 13:
        return _checkingYield(text, muted);
      case 14:
        return _fxPockets(text, muted);
      case 15:
        return _topUpAch(text, muted);
      case 16:
        return _p2pWire(text, muted);
      case 17:
        return _transferConfirm(text, muted);
      case 18:
        return _settlementTracker(text, muted);
      case 19:
        return _paycheckSplitter(text, muted);
      case 20:
        return _familyVaults(text, muted);
      case 21:
        return _metalCards(text, muted);
      case 22:
        return _virtualBurner(text, muted);
      case 23:
        return _cardLimits(text, muted);
      case 24:
        return _geoControls(text, muted);
      default:
        return _walletProvision(meta, text, muted);
    }
  }

  Widget _splash() => Container(
        decoration: const BoxDecoration(gradient: AurexColors.splashGlowGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.auto_awesome, color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 10),
                  const Text('Aurex', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                ]),
                const Spacer(),
                Text('Portfolio tracking', style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                const Text('TRACK EVERY\nPOSITION\nIN REAL TIME',
                    style: TextStyle(color: Colors.white, fontSize: 34, height: 1.05, fontWeight: FontWeight.w800, letterSpacing: -1)),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AurexColors.darkCanvas, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999))),
                    onPressed: () => widget.onNavigate?.call('/011'),
                    child: const Text('Get started', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  Widget _onboardingCard(Color text, Color muted, String step, String title, String sub, String heroVal, Gradient? grad, IconData icon, String next) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                AurexStatusPill(label: step, color: AurexColors.primary),
                TextButton(onPressed: () => widget.onNavigate?.call('/005'), child: Text('Skip', style: TextStyle(color: muted))),
              ]),
              const SizedBox(height: 20),
              AurexBentoCard(
                gradient: grad,
                glowColor: grad == null ? AurexColors.emerald : AurexColors.primary,
                padding: const EdgeInsets.all(24),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(icon, color: grad == null ? AurexColors.emerald : Colors.white, size: 36),
                  const SizedBox(height: 18),
                  Text(heroVal, style: TextStyle(color: grad == null ? text : Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(sub, style: TextStyle(color: grad == null ? muted : Colors.white.withValues(alpha: 0.88), fontSize: 13)),
                ]),
              ),
              const Spacer(),
              Text(title, style: TextStyle(color: text, fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(sub, style: TextStyle(color: muted, fontSize: 14)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AurexColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999))),
                  onPressed: () => widget.onNavigate?.call(next),
                  child: const Text('Continue', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _auth(Color text, Color muted, Color elevated) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AurexStatusPill(label: 'PASSKEY READY', color: AurexColors.emerald),
              const SizedBox(height: 12),
              Text('Welcome back', style: TextStyle(color: text, fontSize: 26, fontWeight: FontWeight.w800)),
              Text('Sign in to Alex Morgan • San Francisco, CA', style: TextStyle(color: muted, fontSize: 12)),
              const SizedBox(height: 18),
              AurexBentoCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Email', style: TextStyle(color: muted, fontSize: 11)),
                  const SizedBox(height: 4),
                  Text('alex.morgan@aurex.finance', style: TextStyle(color: text, fontSize: 15, fontWeight: FontWeight.w600)),
                  const Divider(height: 22),
                  Text('Passkey', style: TextStyle(color: muted, fontSize: 11)),
                  const SizedBox(height: 4),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('••••••••••••', style: TextStyle(color: text, fontSize: 16, letterSpacing: 2)),
                    const Icon(Icons.face_retouching_natural, color: AurexColors.cyan, size: 20),
                  ]),
                ]),
              ),
              const SizedBox(height: 14),
              Row(children: [
                Expanded(child: AurexBentoCard(padding: const EdgeInsets.symmetric(vertical: 14), child: Center(child: Text('Apple ID', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13))))),
                const SizedBox(width: 10),
                Expanded(child: AurexBentoCard(padding: const EdgeInsets.symmetric(vertical: 14), child: Center(child: Text('Google OAuth', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13))))),
              ]),
              const SizedBox(height: 14),
              AurexBentoCard(
                color: elevated,
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Trusted Device', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13)),
                    Text('iPhone 16 Pro • FaceID Enrolled', style: TextStyle(color: muted, fontSize: 11)),
                  ]),
                  const AurexStatusPill(label: 'FIDO2', color: AurexColors.cyan),
                ]),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AurexColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999))),
                  onPressed: () => widget.onNavigate?.call('/011'),
                  child: const Text('Sign In with FaceID', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _otp2fa(Color text, Color muted, bool isDark) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AurexStatusPill(label: 'CREATE ACCOUNT', color: AurexColors.cyan),
              const SizedBox(height: 12),
              Text('Open Aurex Account', style: TextStyle(color: text, fontSize: 25, fontWeight: FontWeight.w800)),
              Text('US Checking (4.85% APY) + Zero-Fee Stock Trading', style: TextStyle(color: muted, fontSize: 12)),
              const SizedBox(height: 16),
              AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Full Legal Name', style: TextStyle(color: muted, fontSize: 11)),
                const SizedBox(height: 3),
                Text('Sarah Jenkins', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 14)),
                const Divider(height: 18),
                Text('Work / Personal Email', style: TextStyle(color: muted, fontSize: 11)),
                const SizedBox(height: 3),
                Text('sarah.jenkins@austin.io', style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 14)),
                const Divider(height: 18),
                Text('US State & Referral', style: TextStyle(color: muted, fontSize: 11)),
                const SizedBox(height: 3),
                const Text('Texas (TX)  •  Code: AUREX100', style: TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700, fontSize: 13)),
              ])),
              const SizedBox(height: 12),
              AurexBentoCard(child: SwitchListTile(contentPadding: EdgeInsets.zero, title: Text('Accept SIPC & Electronic Terms', style: TextStyle(color: text, fontWeight: FontWeight.w600, fontSize: 12.5)), value: _toggleA, activeThumbColor: AurexColors.emerald, onChanged: (v) => setState(() => _toggleA = v))),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AurexColors.cyan, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999))),
                  onPressed: () => widget.onNavigate?.call('/009'),
                  child: const Text('Create Free Account', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _biometrics(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AurexStatusPill(label: 'HARDWARE SECURITY', color: AurexColors.violet),
              const SizedBox(height: 14),
              Text('Biometric & YubiKey', style: TextStyle(color: text, fontSize: 24, fontWeight: FontWeight.w800)),
              const SizedBox(height: 24),
              const Center(child: AurexAllocationRing(size: 160, centerLabel: '100%', centerSub: 'Enclave')),
              const Spacer(),
              AurexBentoCard(child: SwitchListTile(contentPadding: EdgeInsets.zero, title: Text('Require FaceID on Trades > \$500', style: TextStyle(color: text, fontWeight: FontWeight.w600, fontSize: 13)), value: _toggleA, activeThumbColor: AurexColors.primary, onChanged: (v) => setState(() => _toggleA = v))),
            ],
          ),
        ),
      );

  Widget _kyc(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AurexStatusPill(label: 'US FINRA / SEC KYC', color: AurexColors.emerald),
              const SizedBox(height: 14),
              Text('Identity Verification', style: TextStyle(color: text, fontSize: 24, fontWeight: FontWeight.w800)),
              const SizedBox(height: 18),
              AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Legal Name: Alex Morgan', style: TextStyle(color: text, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('Address: 548 Market St, San Francisco, CA', style: TextStyle(color: muted, fontSize: 12)),
                const SizedBox(height: 6),
                const Text('SSN Last 4: •••-••-4821 (Verified)', style: TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700, fontSize: 12)),
              ])),
              const Spacer(),
              const AurexBentoCard(gradient: AurexColors.assetCyanGradient, child: Row(children: [Icon(Icons.badge_outlined, color: Colors.white), SizedBox(width: 12), Expanded(child: Text('Driver License Front & Back Cleared', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)))])),
            ],
          ),
        ),
      );

  Widget _plaidBanks(Color text, Color muted) {
    final banks = ['Chase Sapphire •••• 4829', 'Bank of America •••• 1904', 'Citibank Checking •••• 7731', 'Wells Fargo •••• 5510'];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const AurexStatusPill(label: 'PLAID INSTANT LINK', color: AurexColors.cyan),
          const SizedBox(height: 12),
          Text('Link US Bank', style: TextStyle(color: text, fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 18),
          ...List.generate(banks.length, (i) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AurexBentoCard(
                  onTap: () => setState(() => _selectedIdx = i),
                  color: _selectedIdx == i ? AurexColors.primary.withValues(alpha: 0.14) : null,
                  child: Row(children: [
                    Icon(Icons.account_balance, color: _selectedIdx == i ? AurexColors.primary : muted, size: 20),
                    const SizedBox(width: 12),
                    Expanded(child: Text(banks[i], style: TextStyle(color: text, fontWeight: FontWeight.w600, fontSize: 13))),
                    Icon(_selectedIdx == i ? Icons.check_circle : Icons.circle_outlined, color: _selectedIdx == i ? AurexColors.primary : muted, size: 18),
                  ]),
                ),
              )),
          const SizedBox(height: 8),
          const AurexBentoCard(gradient: AurexColors.assetCyanGradient, child: Row(children: [Icon(Icons.lock_outline, color: Colors.white), SizedBox(width: 10), Expanded(child: Text('256-bit Plaid Encrypted • Instant ACH Ready', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)))])),
          const Spacer(),
          SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AurexColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999))), onPressed: () => widget.onNavigate?.call('/011'), child: const Text('Verify & Link Bank', style: TextStyle(fontWeight: FontWeight.w700)))),
        ]),
      ),
    );
  }

  Widget _riskProfile(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const AurexStatusPill(label: 'PORTFOLIO GOAL', color: AurexColors.primary),
            const SizedBox(height: 12),
            Text('Risk Tolerance', style: TextStyle(color: text, fontSize: 24, fontWeight: FontWeight.w800)),
            const SizedBox(height: 18),
            AurexBentoCard(child: Column(children: [
              Text('Target Annual Return: ${(_sliderVal / 120).toStringAsFixed(1)}%', style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 16)),
              Slider(value: _sliderVal, min: 400, max: 2400, activeColor: AurexColors.primary, onChanged: (v) => setState(() => _sliderVal = v)),
            ])),
            const SizedBox(height: 14),
            const AurexBentoCard(child: AurexBarChart(values: [30, 55, 78, 92], labels: ['Cons.', 'Bal.', 'Growth', 'Alpha'], color: AurexColors.emerald)),
          ]),
        ),
      );

  Widget _balanceOverview({bool forceLight = false}) {
    final isDark = forceLight ? false : Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AurexColors.darkCanvas : AurexColors.lightCanvas;
    final surface = isDark ? AurexColors.darkSurface : AurexColors.lightSurface;
    final text = isDark ? AurexColors.darkText : AurexColors.lightText;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;
    final border = isDark ? AurexColors.darkBorder : AurexColors.lightBorder;
    return Container(
      color: bg,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Column(children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(gradient: AurexColors.balanceMeshGradient, borderRadius: BorderRadius.circular(26)),
              child: Column(children: [
                Row(children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(999)),
                      child: Row(children: [
                        Icon(Icons.search, color: Colors.white.withValues(alpha: 0.85), size: 16),
                        const SizedBox(width: 6),
                        Expanded(child: Text('Search stocks & cash', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 12))),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(width: 34, height: 34, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle), child: const Icon(Icons.person_outline, color: Colors.white, size: 18)),
                ]),
                const SizedBox(height: 20),
                const Text('\$12,467.80', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1)),
                const SizedBox(height: 4),
                Text('▲ 17% (\$2,118.63)', style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12, fontWeight: FontWeight.w600)),
              ]),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: Container(padding: const EdgeInsets.symmetric(vertical: 14), decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: border)), child: Column(children: [Icon(Icons.add, color: text, size: 18), const SizedBox(height: 4), Text('Top Up', style: TextStyle(color: text, fontSize: 11, fontWeight: FontWeight.w600))]))),
              const SizedBox(width: 10),
              Expanded(child: Container(padding: const EdgeInsets.symmetric(vertical: 14), decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: border)), child: Column(children: [Icon(Icons.north_east, color: text, size: 18), const SizedBox(height: 4), Text('Transfer', style: TextStyle(color: text, fontSize: 11, fontWeight: FontWeight.w600))]))),
              const SizedBox(width: 10),
              GestureDetector(onTap: () => widget.onNavigate?.call('/031'), child: Container(width: 64, height: 62, decoration: BoxDecoration(color: AurexColors.primary, borderRadius: BorderRadius.circular(18)), child: const Icon(Icons.grid_view_rounded, color: Colors.white, size: 22))),
            ]),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: 4,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final asset = [AurexMockData.assets[0], AurexMockData.assets[2], AurexMockData.assets[3], AurexMockData.assets[4]][i];
                  final gainColor = asset.isPositive ? (isDark ? AurexColors.emerald : AurexColors.emeraldLight) : (isDark ? AurexColors.crimson : AurexColors.crimsonLight);
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                    decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
                    child: Row(children: [
                      Container(width: 36, height: 36, alignment: Alignment.center, decoration: BoxDecoration(color: isDark ? AurexColors.darkElevated : AurexColors.lightElevated, borderRadius: BorderRadius.circular(10)), child: Text(asset.ticker.substring(0, 2), style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 12))),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(asset.ticker, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 14)), Text(asset.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: muted, fontSize: 11))])),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(asset.price, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13)), Text(asset.changePct, style: TextStyle(color: gainColor, fontWeight: FontWeight.w600, fontSize: 11))]),
                    ]),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            AurexBottomNav(activeIndex: 0, onTap: (idx) => widget.onNavigate?.call(['/011', '/021', '/031', '/041', '/091'][idx])),
          ]),
        ),
      ),
    );
  }

  Widget _checkingYield(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('High-Yield Checking', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), AurexStatusPill(label: '4.85% APY', color: AurexColors.emerald)]),
            const SizedBox(height: 16),
            const AurexBentoCard(gradient: AurexColors.assetCyanGradient, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Swept Cash Balance', style: TextStyle(color: Colors.white70, fontSize: 12)), SizedBox(height: 4), Text('\$38,412.90', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)), SizedBox(height: 4), Text('+\$155.25 earned this month', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600))])),
            const SizedBox(height: 16),
            const AurexBentoCard(child: AurexBarChart(values: [118, 129, 138, 146, 155], labels: ['Aug', 'Sep', 'Oct', 'Nov', 'Dec'], color: AurexColors.emerald)),
          ]),
        ),
      );

  Widget _fxPockets(Color text, Color muted) {
    final fx = [('USD', '\$18,450.00', 'US Dollar'), ('EUR', '€6,240.80', 'Euro Interbank'), ('GBP', '£3,115.00', 'British Pound'), ('JPY', '¥412,000', 'Japanese Yen')];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const AurexStatusPill(label: '0.00% FX SPREAD', color: AurexColors.cyan),
          const SizedBox(height: 10),
          Text('Multi-Currency Pockets', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 14),
          ...fx.map((r) => Padding(padding: const EdgeInsets.only(bottom: 10), child: AurexBentoCard(child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(r.$1, style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 15)), Text(r.$3, style: TextStyle(color: muted, fontSize: 11))]), Text(r.$2, style: TextStyle(color: text, fontWeight: FontWeight.w800, fontSize: 16))])))),
          const SizedBox(height: 8),
          const AurexBentoCard(gradient: AurexColors.balanceMeshGradient, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Live Interbank Rate', style: TextStyle(color: Colors.white70, fontSize: 11)), Text('1 USD = 0.92 EUR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16))]), AurexStatusPill(label: 'SWAP NOW', color: Colors.black26, filled: true)])),
          const Spacer(),
          AurexBottomNav(activeIndex: 3, onTap: (idx) => widget.onNavigate?.call(['/011', '/021', '/031', '/041', '/091'][idx])),
        ]),
      ),
    );
  }

  Widget _topUpAch(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const AurexStatusPill(label: 'INSTANT ACH', color: AurexColors.primary),
            const SizedBox(height: 10),
            Text('Top Up Buying Power', style: TextStyle(color: text, fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            AurexBentoCard(glowColor: AurexColors.primary, child: Column(children: [Text('\$${_sliderVal.round()}.00', style: TextStyle(color: text, fontSize: 38, fontWeight: FontWeight.w800)), Slider(value: _sliderVal, min: 100, max: 10000, activeColor: AurexColors.primary, onChanged: (v) => setState(() => _sliderVal = v)), Text('From Chase Sapphire •••• 4829', style: TextStyle(color: muted, fontSize: 12))])),
            const Spacer(),
            SizedBox(width: double.infinity, height: 50, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AurexColors.primary, foregroundColor: Colors.white), onPressed: () {}, child: const Text('Deposit Instantly'))),
          ]),
        ),
      );

  Widget _p2pWire(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('P2P & FedWire Transfer', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            const AurexBentoCard(child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Sarah Jenkins • Austin, TX', style: TextStyle(fontWeight: FontWeight.w700)), Text('FedNow Instant • \$0 Fee', style: TextStyle(color: AurexColors.emerald, fontSize: 11))]), Text('\$1,450.00', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800))])),
            const SizedBox(height: 12),
            const AurexBentoCard(child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Marcus Vance • New York, NY', style: TextStyle(fontWeight: FontWeight.w700)), Text('Domestic Wire • Same Day', style: TextStyle(color: AurexColors.cyan, fontSize: 11))]), Text('\$6,800.00', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800))])),
          ]),
        ),
      );

  Widget _transferConfirm(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const AurexStatusPill(label: 'REVIEW WIRE', color: AurexColors.amber),
            const SizedBox(height: 14),
            Text('\$4,250.00', style: TextStyle(color: text, fontSize: 38, fontWeight: FontWeight.w800)),
            Text('To Marcus Vance • Bank of America ••1904', style: TextStyle(color: muted, fontSize: 13)),
            const SizedBox(height: 20),
            const AurexBentoCard(child: Column(children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Routing'), Text('121000358')]), Divider(height: 22), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Wire Fee'), Text('\$0.00 (Aurex Black)', style: TextStyle(color: AurexColors.emerald))])])),
          ]),
        ),
      );

  Widget _settlementTracker(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const AurexStatusPill(label: 'FEDNOW SETTLED', color: AurexColors.emerald),
            const SizedBox(height: 14),
            Text('TX #94821 Cleared', style: TextStyle(color: text, fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 18),
            const AurexBentoCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('✓ Initiated — 2:14:02 PM EST', style: TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700)), SizedBox(height: 10), Text('✓ AML & Fraud Cleared — 2:14:03 PM EST', style: TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w700)), SizedBox(height: 10), Text('✓ Settled in Recipient Bank — 2:14:05 PM EST', style: TextStyle(color: AurexColors.cyan, fontWeight: FontWeight.w700))])),
          ]),
        ),
      );

  Widget _paycheckSplitter(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Paycheck Auto-Splitter', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            Text('Next Direct Deposit: \$4,850.00 (Dec 15)', style: TextStyle(color: muted, fontSize: 12)),
            const SizedBox(height: 16),
            const AurexBentoCard(child: Row(children: [AurexAllocationRing(size: 100, centerLabel: '20%', centerSub: 'Invested'), SizedBox(width: 14), Expanded(child: Text('55% Checking (\$2,667)\n25% 4.85% Sweep (\$1,212)\n20% VOO ETF (\$970)', style: TextStyle(fontSize: 12.5, height: 1.5, fontWeight: FontWeight.w600)))])),
          ]),
        ),
      );

  Widget _familyVaults(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Joint & Family Vaults', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            const AurexBentoCard(child: ListTile(contentPadding: EdgeInsets.zero, title: Text('Household Checking'), subtitle: Text('Alex + Jordan • \$1,500/wk cap'), trailing: Text('\$9,420.00', style: TextStyle(fontWeight: FontWeight.w800)))),
            const SizedBox(height: 10),
            const AurexBentoCard(child: ListTile(contentPadding: EdgeInsets.zero, title: Text('529 College Fund'), subtitle: Text('Auto-DCA \$350/mo'), trailing: Text('\$21,640.00', style: TextStyle(color: AurexColors.emerald, fontWeight: FontWeight.w800)))),
          ]),
        ),
      );

  Widget _metalCards(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Obsidian & Rose Cards', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), AurexStatusPill(label: 'ACTIVE', color: AurexColors.emerald)]),
            const SizedBox(height: 16),
            Container(
              height: 185,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF1E2235), Color(0xFF0A0B10)]), borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white24)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('AUREX OBSIDIAN METAL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1)),
                Spacer(),
                Text('4532  ••••  ••••  8824', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                SizedBox(height: 10),
                Text('2% NVDA Stock-Back • \$3,140 Spent', style: TextStyle(color: AurexColors.emerald, fontSize: 11, fontWeight: FontWeight.w700)),
              ]),
            ),
            const SizedBox(height: 14),
            Container(
              height: 130,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(gradient: AurexColors.balanceMeshGradient, borderRadius: BorderRadius.circular(22)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('AUREX ROSE VIRTUAL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)),
                Spacer(),
                Text('4916  ••••  ••••  3109', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                Text('Apple Pay & Google Pay Ready', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ]),
            ),
            const Spacer(),
            const AurexBentoCard(child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Monthly Card Spend', style: TextStyle(fontWeight: FontWeight.w700)), Text('\$3,140 / \$10,000', style: TextStyle(color: AurexColors.cyan, fontWeight: FontWeight.w800))])),
            const SizedBox(height: 10),
            AurexBottomNav(activeIndex: 1, onTap: (idx) => widget.onNavigate?.call(['/011', '/021', '/031', '/041', '/091'][idx])),
          ]),
        ),
      );

  Widget _virtualBurner(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const AurexStatusPill(label: '1-TIME BURNER', color: AurexColors.primary),
            const SizedBox(height: 12),
            Text('Disposable Virtual Card', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            Container(height: 165, padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: AurexColors.balanceMeshGradient, borderRadius: BorderRadius.circular(24)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('AUTO-DESTRUCT AFTER 1 CHARGE', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w700)), Spacer(), Text('4916  8821  0412  3109', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)), SizedBox(height: 8), Text('EXP 04/29  •  CVV 842  •  CAP \$250', style: TextStyle(color: Colors.white, fontSize: 12))])),
          ]),
        ),
      );

  Widget _cardLimits(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Card Freeze & Limits', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            AurexBentoCard(child: Column(children: [
              SwitchListTile(contentPadding: EdgeInsets.zero, title: Text('Freeze Physical Card', style: TextStyle(color: text, fontWeight: FontWeight.w600)), value: _toggleB, activeThumbColor: AurexColors.primary, onChanged: (v) => setState(() => _toggleB = v)),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Daily ATM Limit', style: TextStyle(color: muted)), Text('\$${_sliderVal.round()}', style: TextStyle(color: text, fontWeight: FontWeight.w800))]),
              Slider(value: _sliderVal, min: 200, max: 5000, activeColor: AurexColors.cyan, onChanged: (v) => setState(() => _sliderVal = v)),
            ])),
          ]),
        ),
      );

  Widget _geoControls(Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Merchant & Geo Controls', style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            AurexBentoCard(child: Column(children: [
              SwitchListTile(contentPadding: EdgeInsets.zero, title: Text('Location-Match (SF Bay Area)', style: TextStyle(color: text, fontSize: 13)), value: _toggleA, activeThumbColor: AurexColors.emerald, onChanged: (v) => setState(() => _toggleA = v)),
              SwitchListTile(contentPadding: EdgeInsets.zero, title: Text('Block Gambling & Wire Cash', style: TextStyle(color: text, fontSize: 13)), value: true, activeThumbColor: AurexColors.primary, onChanged: (_) {}),
            ])),
          ]),
        ),
      );

  Widget _walletProvision(List<String> meta, Color text, Color muted) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const AurexStatusPill(label: 'NFC CONTACTLESS', color: AurexColors.emerald),
            const SizedBox(height: 14),
            Text(meta[1], style: TextStyle(color: text, fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            const AurexBentoCard(gradient: AurexColors.assetCyanGradient, child: Row(children: [Icon(Icons.contactless, color: Colors.white, size: 32), SizedBox(width: 14), Expanded(child: Text('Added to Apple Wallet & Google Pay • Ready for Tap-to-Pay', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)))])),
          ]),
        ),
      );
}
