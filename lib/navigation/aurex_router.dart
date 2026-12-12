import 'package:flutter/material.dart';
import '../data/aurex_mock_data.dart';
import '../screens/batch_1_screens.dart';
import '../screens/batch_2_screens.dart';
import '../screens/batch_3_screens.dart';
import '../screens/batch_4_screens.dart';
import '../screens/desktop_100_screens.dart';
import '../theme/aurex_theme.dart';
import '../widgets/aurex_components.dart';

class AurexRouter {
  static Widget buildScreen(String routeName, ValueChanged<String> onNavigate) {
    final clean = routeName.replaceAll('/', '').trim().toUpperCase();

    if (clean == 'GALLERY' || clean.isEmpty) {
      return _AurexGalleryHub(onNavigate: onNavigate);
    }

    if (clean.startsWith('D')) {
      final numPart = int.tryParse(clean.substring(1)) ?? 1;
      return AurexDesktopScreen(
        screenNum: numPart.clamp(1, 100),
        onNavigate: onNavigate,
      );
    }

    final mobileNum = (int.tryParse(clean) ?? 1).clamp(1, 100);
    if (mobileNum <= 25) {
      return AurexBatch1Screen(screenNum: mobileNum, onNavigate: onNavigate);
    }
    if (mobileNum <= 50) {
      return AurexBatch2Screen(screenNum: mobileNum, onNavigate: onNavigate);
    }
    if (mobileNum <= 75) {
      return AurexBatch3Screen(screenNum: mobileNum, onNavigate: onNavigate);
    }
    return AurexBatch4Screen(screenNum: mobileNum, onNavigate: onNavigate);
  }
}

class _AurexGalleryHub extends StatefulWidget {
  final ValueChanged<String> onNavigate;
  const _AurexGalleryHub({required this.onNavigate});

  @override
  State<_AurexGalleryHub> createState() => _AurexGalleryHubState();
}

class _AurexGalleryHubState extends State<_AurexGalleryHub> {
  int _selectedCluster = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? AurexColors.darkText : AurexColors.lightText;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;
    final screens = AurexMockData.mobileScreens
        .where((s) => s.cluster == AurexMockData.clusters[_selectedCluster])
        .toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AurexBentoCard(
              gradient: AurexColors.balanceMeshGradient,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('AUREX BANK & TRADE',
                      style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                  const SizedBox(height: 6),
                  const Text('200 AAA Screens\n100 Mobile + 100 Desktop',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, height: 1.2)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => widget.onNavigate('/011'),
                        child: const AurexStatusPill(label: 'Hero Overview 011 ↗', color: Colors.black26, filled: true),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => widget.onNavigate('/031'),
                        child: const AurexStatusPill(label: 'AMZN Chart 031 ↗', color: Colors.black26, filled: true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: AurexMockData.clusters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final sel = _selectedCluster == i;
                  return ChoiceChip(
                    label: Text(AurexMockData.clusters[i], style: const TextStyle(fontSize: 11)),
                    selected: sel,
                    selectedColor: AurexColors.primary,
                    labelStyle: TextStyle(color: sel ? Colors.white : text, fontWeight: FontWeight.w700),
                    onSelected: (_) => setState(() => _selectedCluster = i),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: screens.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final s = screens[i];
                  return AurexBentoCard(
                    onTap: () => widget.onNavigate('/${s.id}'),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        AurexStatusPill(label: s.id, color: s.isFree ? AurexColors.emerald : AurexColors.primary),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.title, style: TextStyle(color: text, fontWeight: FontWeight.w700, fontSize: 13)),
                              Text(s.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: muted, fontSize: 11)),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios_rounded, color: muted, size: 14),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
