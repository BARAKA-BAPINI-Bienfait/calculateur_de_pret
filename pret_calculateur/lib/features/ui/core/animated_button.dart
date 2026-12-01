import 'package:material_ui/material_ui.dart';
import 'package:pret_calculateur/config/app_color.dart';

import 'package:material_ui/material_ui.dart';
import 'package:pret_calculateur/config/app_color.dart';

class AnimatedButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool expanded;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final double fontSize;

  const AnimatedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expanded = false,
    this.height,
    this.padding,
    this.radius = 30,
    this.fontSize = 16,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final double lift = _pressed ? 3 : (_hovered ? -4 : 0);
    final double scale = _pressed ? 0.96 : 1.0;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          height: widget.height,
          padding: widget.padding,
          alignment: widget.expanded ? Alignment.center : null,
          transformAlignment: Alignment.center,
          transform: Matrix4.diagonal3Values(scale, scale, 1)
            ..setTranslationRaw(0, lift, 0),
          decoration: BoxDecoration(
            color: AppColor.bouton,
            borderRadius: BorderRadius.circular(widget.radius),
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withValues(alpha: _pressed ? 0.3 : 0.0),
                blurRadius: _pressed ? 20 : 0,
                spreadRadius: _pressed ? 14 : 0,
                offset: Offset.zero,
              ),
            ],
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: AppColor.champtext,
              fontSize: widget.fontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
