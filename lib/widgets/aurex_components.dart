import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/aurex_theme.dart';

/// Hairline Bento Card with 2026 Liquid Glass depth, optional ambient glow & 1px border
class AurexBentoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Gradient? gradient;
  final Color? color;
  final Color? glowColor;
  final double radius;
  final VoidCallback? onTap;

  const AurexBentoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.gradient,
    this.color,
    this.glowColor,
    this.radius = 22,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = color ?? (isDark ? AurexColors.darkSurface : AurexColors.lightSurface);
    final border = isDark ? AurexColors.darkBorder : AurexColors.lightBorder;

    final box = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? bg : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: gradient == null ? Border.all(color: border, width: 1) : Border.all(color: Colors.white.withValues(alpha: 0.14), width: 1),
        boxShadow: glowColor != null
            ? [
                BoxShadow(
                  color: glowColor!.withValues(alpha: isDark ? 0.24 : 0.16),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ]
            : (isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]),
      ),
      child: child,
    );

    if (onTap == null) return box;
    return GestureDetector(onTap: onTap, child: box);
  }
}

/// Live Status Pill (e.g. LIVE, +3.05%, 99.9%)
class AurexStatusPill extends StatelessWidget {
  final String label;
  final Color color;
  final bool filled;

  const AurexStatusPill({
    super.key,
    required this.label,
    required this.color,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: filled ? color : color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: filled ? null : Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: filled ? Colors.white : color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

/// CustomPainter Candlestick Chart (matches AMZN screen in reference)
class AurexCandlestickChart extends StatelessWidget {
  final double height;
  final int seed;

  const AurexCandlestickChart({
    super.key,
    this.height = 170,
    this.seed = 42,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _CandlestickPainter(isDark: isDark, seed: seed),
      ),
    );
  }
}

class _CandlestickPainter extends CustomPainter {
  final bool isDark;
  final int seed;

  _CandlestickPainter({required this.isDark, required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = (isDark ? Colors.white : Colors.black).withValues(alpha: 0.06)
      ..strokeWidth = 1;

    for (var i = 1; i <= 4; i++) {
      final y = size.height * (i / 5);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final rng = math.Random(seed);
    const count = 22;
    final step = size.width / count;
    double price = 0.55;

    for (var i = 0; i < count; i++) {
      final delta = (rng.nextDouble() - 0.45) * 0.18;
      final open = price.clamp(0.15, 0.85);
      final close = (open + delta).clamp(0.12, 0.88);
      final high = (math.max(open, close) + rng.nextDouble() * 0.08).clamp(0.05, 0.95);
      final low = (math.min(open, close) - rng.nextDouble() * 0.08).clamp(0.05, 0.95);
      price = close;

      final isUp = close >= open;
      final color = isUp ? AurexColors.cyan : AurexColors.primary;
      final x = i * step + step * 0.5;

      final wickPaint = Paint()
        ..color = color.withValues(alpha: 0.75)
        ..strokeWidth = 1.6;
      canvas.drawLine(
        Offset(x, size.height * (1 - high)),
        Offset(x, size.height * (1 - low)),
        wickPaint,
      );

      final bodyTop = size.height * (1 - math.max(open, close));
      final bodyBottom = size.height * (1 - math.min(open, close));
      final bodyRect = RRect.fromRectAndRadius(
        Rect.fromLTRB(
          x - step * 0.28,
          bodyTop,
          x + step * 0.28,
          math.max(bodyBottom, bodyTop + 4),
        ),
        const Radius.circular(2.5),
      );
      canvas.drawRRect(bodyRect, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant _CandlestickPainter oldDelegate) =>
      oldDelegate.isDark != isDark || oldDelegate.seed != seed;
}

/// CustomPainter Sparkline / Area Chart
class AurexSparkline extends StatelessWidget {
  final List<double> points;
  final Color color;
  final double height;

  const AurexSparkline({
    super.key,
    required this.points,
    required this.color,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _SparklinePainter(points: points, color: color),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> points;
  final Color color;

  _SparklinePainter({required this.points, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final minV = points.reduce(math.min);
    final maxV = points.reduce(math.max);
    final span = (maxV - minV).abs() < 0.001 ? 1.0 : (maxV - minV);

    final path = Path();
    final fillPath = Path();

    for (var i = 0; i < points.length; i++) {
      final x = (i / (points.length - 1)) * size.width;
      final y = size.height - ((points[i] - minV) / span) * (size.height * 0.8) - size.height * 0.1;
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }
    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.28), color.withValues(alpha: 0.0)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.points != points;
}

/// CustomPainter Portfolio Allocation Ring
class AurexAllocationRing extends StatelessWidget {
  final double size;
  final String centerLabel;
  final String centerSub;

  const AurexAllocationRing({
    super.key,
    this.size = 132,
    this.centerLabel = '\$148.9K',
    this.centerSub = 'Allocated',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _RingPainter(),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                centerLabel,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: isDark ? AurexColors.darkText : AurexColors.lightText,
                ),
              ),
              Text(
                centerSub,
                style: TextStyle(
                  fontSize: 11,
                  color: isDark ? AurexColors.darkMuted : AurexColors.lightMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final inset = rect.deflate(10);
    const segments = [
      (0.42, AurexColors.primary),
      (0.28, AurexColors.cyan),
      (0.18, AurexColors.emerald),
      (0.12, AurexColors.violet),
    ];
    double start = -math.pi / 2;
    for (final seg in segments) {
      final sweep = seg.$1 * math.pi * 2 - 0.08;
      canvas.drawArc(
        inset,
        start,
        sweep,
        false,
        Paint()
          ..color = seg.$2
          ..style = PaintingStyle.stroke
          ..strokeWidth = 12
          ..strokeCap = StrokeCap.round,
      );
      start += seg.$1 * math.pi * 2;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Interactive Bottom Navigation Bar matching the reference screenshot
class AurexBottomNav extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int>? onTap;

  const AurexBottomNav({
    super.key,
    this.activeIndex = 2,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AurexColors.darkSurface : AurexColors.lightSurface;
    final border = isDark ? AurexColors.darkBorder : AurexColors.lightBorder;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;

    final icons = [
      Icons.home_rounded,
      Icons.credit_card_rounded,
      Icons.show_chart_rounded,
      Icons.account_balance_wallet_rounded,
      Icons.settings_rounded,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(icons.length, (i) {
          final isCenter = i == 2;
          final selected = i == activeIndex;
          return GestureDetector(
            onTap: () => onTap?.call(i),
            child: Container(
              width: isCenter ? 46 : 38,
              height: isCenter ? 46 : 38,
              decoration: BoxDecoration(
                color: isCenter
                    ? AurexColors.primary
                    : (selected ? AurexColors.primary.withValues(alpha: 0.14) : Colors.transparent),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icons[i],
                size: 20,
                color: isCenter ? Colors.white : (selected ? AurexColors.primary : muted),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// 2026 Bar Chart Widget for Cashflow, Dividends, Volume & Earnings
class AurexBarChart extends StatelessWidget {
  final List<double> values;
  final List<String> labels;
  final Color color;
  final double height;

  const AurexBarChart({
    super.key,
    required this.values,
    required this.labels,
    this.color = AurexColors.cyan,
    this.height = 110,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = isDark ? AurexColors.darkMuted : AurexColors.lightMuted;
    final maxV = values.reduce(math.max);
    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(values.length, (i) {
          final frac = maxV <= 0 ? 0.5 : (values[i] / maxV).clamp(0.15, 1.0);
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        heightFactor: frac,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [color, color.withValues(alpha: 0.35)],
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(labels[i], style: TextStyle(color: muted, fontSize: 10, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
