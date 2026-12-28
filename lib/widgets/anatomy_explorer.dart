import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../models/animal.dart';
import '../models/meat_cut.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'animal_card.dart';
import 'meatwise_asset_image.dart';

/// Ilustrasi 2D + hotspot interaktif berbasis koordinat proporsional (0..1).
///
/// Lapisan (bawah ke atas): glow crimson -> line-art cream -> line-art crimson
/// yang di-mask radial di sekitar hotspot aktif -> hotspot -> pin label.
class AnatomyExplorer extends StatefulWidget {
  const AnatomyExplorer({
    super.key,
    required this.animal,
    required this.cuts,
    required this.activeCutId,
    required this.onCutSelected,
  });

  final Animal animal;
  final List<MeatCut> cuts;
  final String? activeCutId;
  final ValueChanged<MeatCut> onCutSelected;

  @override
  State<AnatomyExplorer> createState() => _AnatomyExplorerState();
}

class _AnatomyExplorerState extends State<AnatomyExplorer>
    with SingleTickerProviderStateMixin {
  static const double _hitSize = 36;

  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  MeatCut? get _activeCut {
    for (final cut in widget.cuts) {
      if (cut.id == widget.activeCutId) return cut;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = math.min(constraints.maxWidth, constraints.maxHeight);
        final active = _activeCut;
        final target = active == null
            ? const Offset(0.5, 0.5)
            : Offset(active.hotspotX, active.hotspotY);

        return Center(
          child: SizedBox.square(
            dimension: side,
            child: TweenAnimationBuilder<Offset>(
              tween: Tween<Offset>(end: target),
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeOutCubic,
              builder: (context, focus, _) {
                final focusPx = Offset(focus.dx * side, focus.dy * side);
                final glowSize = side * 0.55;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    if (active != null)
                      Positioned(
                        left: focusPx.dx - glowSize / 2,
                        top: focusPx.dy - glowSize / 2,
                        width: glowSize,
                        height: glowSize,
                        child: const IgnorePointer(child: _CrimsonGlow()),
                      ),
                    Positioned.fill(
                      child: Hero(
                        tag: AnimalCard.heroTag(widget.animal.id),
                        child: MeatWiseAssetImage(
                          widget.animal.imageAsset,
                          fit: BoxFit.contain,
                          fallbackIcon: LucideIcons.beef,
                          fallbackLabel: 'Ilustrasi ${widget.animal.name}',
                        ),
                      ),
                    ),
                    if (active != null)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: ShaderMask(
                            blendMode: BlendMode.dstIn,
                            shaderCallback: (rect) => RadialGradient(
                              center: Alignment(
                                focus.dx * 2 - 1,
                                focus.dy * 2 - 1,
                              ),
                              radius: 0.17,
                              colors: const [
                                Colors.white,
                                Colors.white,
                                Color(0x00FFFFFF),
                              ],
                              stops: const [0, 0.45, 1],
                            ).createShader(rect),
                            child: Image.asset(
                              widget.animal.highlightAsset,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  const SizedBox.shrink(),
                            ),
                          ),
                        ),
                      ),
                    for (final cut in widget.cuts)
                      Positioned(
                        left: cut.hotspotX * side - _hitSize / 2,
                        top: cut.hotspotY * side - _hitSize / 2,
                        child: _Hotspot(
                          label: cut.name,
                          active: cut.id == widget.activeCutId,
                          pulse: _pulse,
                          size: _hitSize,
                          onTap: () => widget.onCutSelected(cut),
                        ),
                      ),
                    if (active != null)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: CustomSingleChildLayout(
                            delegate: _PinLabelDelegate(
                              anchor: focusPx,
                              obstacles: [
                                for (final cut in widget.cuts)
                                  if (cut.id != active.id)
                                    Offset(
                                      cut.hotspotX * side,
                                      cut.hotspotY * side,
                                    ),
                              ],
                            ),
                            child: _PinLabel(label: active.name),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _CrimsonGlow extends StatelessWidget {
  const _CrimsonGlow();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            AppColors.accentCrimson.withValues(alpha: 0.38),
            AppColors.accentCrimsonDeep.withValues(alpha: 0.32),
            AppColors.accentCrimsonDeep.withValues(alpha: 0),
          ],
          stops: const [0, 0.38, 1],
        ),
      ),
    );
  }
}

class _Hotspot extends StatelessWidget {
  const _Hotspot({
    required this.label,
    required this.active,
    required this.pulse,
    required this.size,
    required this.onTap,
  });

  final String label;
  final bool active;
  final Animation<double> pulse;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: active,
      label: 'Bagian $label',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.square(
          dimension: size,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              if (active)
                AnimatedBuilder(
                  animation: pulse,
                  builder: (context, _) {
                    final t = Curves.easeOut.transform(pulse.value);
                    final ring = 22 + 24 * t;
                    return Container(
                      width: ring,
                      height: ring,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.accentCrimson.withValues(
                            alpha: (1 - t) * 0.75,
                          ),
                          width: 1.6,
                        ),
                      ),
                    );
                  },
                ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOut,
                width: active ? 26 : 18,
                height: active ? 26 : 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active
                      ? AppColors.accentCrimson.withValues(alpha: 0.22)
                      : AppColors.bgCanvas.withValues(alpha: 0.55),
                  border: Border.all(
                    color: active
                        ? AppColors.accentCrimson
                        : AppColors.accentCream.withValues(alpha: 0.7),
                    width: active ? 2 : 1.2,
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOut,
                width: active ? 10 : 7,
                height: active ? 10 : 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active
                      ? AppColors.accentCrimson
                      : AppColors.accentCream,
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: AppColors.accentCrimson.withValues(
                              alpha: 0.8,
                            ),
                            blurRadius: 10,
                          ),
                        ]
                      : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pill gelap ber-border crimson di dekat hotspot aktif.
class _PinLabel extends StatelessWidget {
  const _PinLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.bgPrimary.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.accentCrimson),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentCrimson.withValues(alpha: 0.25),
            blurRadius: 14,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.accentCrimson,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 7),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: Text(
              label,
              key: ValueKey(label),
              style: AppTextStyles.label,
            ),
          ),
        ],
      ),
    );
  }
}

/// Menempatkan pin label di atas / bawah / kanan / kiri hotspot aktif,
/// memilih posisi pertama yang tidak menutupi hotspot lain & tetap di area.
class _PinLabelDelegate extends SingleChildLayoutDelegate {
  _PinLabelDelegate({required this.anchor, required this.obstacles});

  final Offset anchor;
  final List<Offset> obstacles;

  static const double _gap = 20;
  static const double _margin = 4;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size child) {
    double clampX(double x) =>
        x.clamp(_margin, math.max(_margin, size.width - child.width - _margin));

    final candidates = [
      Offset(
        clampX(anchor.dx - child.width / 2),
        anchor.dy - _gap - child.height,
      ),
      Offset(clampX(anchor.dx - child.width / 2), anchor.dy + _gap),
      Offset(anchor.dx + _gap, anchor.dy - child.height / 2),
      Offset(anchor.dx - _gap - child.width, anchor.dy - child.height / 2),
    ];

    Offset best = candidates.first;
    var bestScore = double.infinity;
    for (final position in candidates) {
      final rect = position & child;
      final inBounds =
          rect.left >= 0 &&
          rect.top >= 0 &&
          rect.right <= size.width &&
          rect.bottom <= size.height;
      final hits = obstacles
          .where((point) => rect.inflate(10).contains(point))
          .length;
      final score = hits * 10.0 + (inBounds ? 0 : 5);
      if (score < bestScore) {
        bestScore = score;
        best = position;
      }
      if (score == 0) break;
    }
    return best;
  }

  @override
  bool shouldRelayout(_PinLabelDelegate oldDelegate) =>
      oldDelegate.anchor != anchor || oldDelegate.obstacles != obstacles;
}
