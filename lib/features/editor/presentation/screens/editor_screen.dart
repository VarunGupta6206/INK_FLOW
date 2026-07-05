import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_spacing.dart';

/// Writing Canvas / Editor screen matching Stitch design.
/// Features: paper texture, floating toolbar, color palette, focus mode.
class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key, required this.notebookId});

  final String notebookId;

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen>
    with TickerProviderStateMixin {
  int _selectedTool = 0;
  int _selectedColor = 0;
  bool _isFocusMode = false;

  late final AnimationController _focusController;
  late final Animation<double> _uiOpacity;

  @override
  void initState() {
    super.initState();
    _focusController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _uiOpacity = Tween<double>(begin: 1.0, end: 0.15).animate(
      CurvedAnimation(parent: _focusController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _focusController.dispose();
    super.dispose();
  }

  void _enterFocusMode() {
    setState(() => _isFocusMode = true);
    _focusController.forward();
  }

  void _exitFocusMode() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _isFocusMode) {
        setState(() => _isFocusMode = false);
        _focusController.reverse();
      }
    });
  }

  static const _tools = [
    _ToolItem(icon: Icons.edit, label: 'Pen'),
    _ToolItem(icon: Icons.draw, label: 'Pencil'),
    _ToolItem(icon: Icons.highlight, label: 'Highlighter'),
    _ToolItem(icon: Icons.auto_fix_off, label: 'Eraser'),
    _ToolItem(icon: Icons.text_fields, label: 'Text'),
  ];

  static const _inkColors = [
    AppColors.inkDeepNavy,
    AppColors.inkRed,
    AppColors.inkGold,
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          // ─── Paper texture canvas ───
          Positioned.fill(
            child: GestureDetector(
              onPanStart: (_) => _enterFocusMode(),
              onPanEnd: (_) => _exitFocusMode(),
              child: Container(
                color: colorScheme.surface,
                child: CustomPaint(
                  painter: _PaperTexturePainter(
                    dotColor: colorScheme.surfaceContainerHighest,
                  ),
                  child: CustomPaint(
                    painter: _StrokePreviewPainter(
                      strokeColor: colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ─── Top App Bar ───
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _uiOpacity,
              child: SafeArea(
                bottom: false,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.menu),
                        style: IconButton.styleFrom(
                          foregroundColor: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Text(
                        AppConstants.appName,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const Spacer(),
                      Text(
                        'Chapter 3: The Silent Forest',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.search),
                        style: IconButton.styleFrom(
                          foregroundColor: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ─── Floating Toolbar ───
          Positioned(
            bottom: AppSpacing.xl,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _uiOpacity,
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLowest.withValues(
                          alpha: 0.9,
                        ),
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: colorScheme.outlineVariant),
                        boxShadow: AppShadows.toolbar,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Tool buttons
                          ..._tools.asMap().entries.map((entry) {
                            final isSelected = _selectedTool == entry.key;
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                              ),
                              child: _ToolButton(
                                icon: entry.value.icon,
                                isSelected: isSelected,
                                onTap: () {
                                  setState(() => _selectedTool = entry.key);
                                },
                              ),
                            );
                          }),

                          // Divider
                          Container(
                            width: 1,
                            height: 24,
                            margin: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                            ),
                            color: colorScheme.outlineVariant,
                          ),

                          // Color palette
                          ..._inkColors.asMap().entries.map((entry) {
                            final isSelected = _selectedColor == entry.key;
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() => _selectedColor = entry.key);
                                },
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: entry.value,
                                    shape: BoxShape.circle,
                                    border: isSelected
                                        ? Border.all(
                                            color: colorScheme.outlineVariant,
                                            width: 2,
                                          )
                                        : null,
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: entry.value.withValues(
                                                alpha: 0.4,
                                              ),
                                              blurRadius: 4,
                                            ),
                                          ]
                                        : null,
                                  ),
                                ),
                              ),
                            );
                          }),

                          // Divider
                          Container(
                            width: 1,
                            height: 24,
                            margin: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                            ),
                            color: colorScheme.outlineVariant,
                          ),

                          // More options
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.more_vert, size: 20),
                            style: IconButton.styleFrom(
                              foregroundColor: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tool descriptor used by the editor's floating toolbar.
class _ToolItem {
  const _ToolItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// Tool button in the floating toolbar.
class _ToolButton extends StatelessWidget {
  const _ToolButton({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.durationFast,
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : Colors.transparent,
          shape: BoxShape.circle,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                  ),
                ]
              : null,
        ),
        transform: isSelected
            ? (Matrix4.identity()..scaleByDouble(0.95, 0.95, 1.0, 1.0))
            : Matrix4.identity(),
        transformAlignment: Alignment.center,
        child: Icon(
          icon,
          size: 24,
          color: isSelected
              ? colorScheme.onPrimary
              : colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Paper texture painter.
class _PaperTexturePainter extends CustomPainter {
  _PaperTexturePainter({required this.dotColor});
  final Color dotColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dotColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;

    const spacing = 24.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 0.5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PaperTexturePainter old) =>
      dotColor != old.dotColor;
}

/// Preview strokes painter (simulated ink strokes).
class _StrokePreviewPainter extends CustomPainter {
  _StrokePreviewPainter({required this.strokeColor});
  final Color strokeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final path1 = Path()
      ..moveTo(size.width * 0.2, size.height * 0.375)
      ..quadraticBezierTo(
        size.width * 0.3,
        size.height * 0.3125,
        size.width * 0.4,
        size.height * 0.4,
      )
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.48,
        size.width * 0.6,
        size.height * 0.35,
      )
      ..quadraticBezierTo(
        size.width * 0.7,
        size.height * 0.24,
        size.width * 0.8,
        size.height * 0.4375,
      );

    canvas.drawPath(path1, paint);

    final paint2 = Paint()
      ..color = strokeColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final path2 = Path()
      ..moveTo(size.width * 0.25, size.height * 0.5)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.5625,
        size.width * 0.45,
        size.height * 0.475,
      )
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.39,
        size.width * 0.65,
        size.height * 0.525,
      );

    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant _StrokePreviewPainter old) =>
      strokeColor != old.strokeColor;
}
