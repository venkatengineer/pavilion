import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GlowButton extends StatefulWidget {
  const GlowButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  State<GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<GlowButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppTheme.lime.withValues(alpha: _pressed ? 0.8 : 0.35),
            blurRadius: _pressed ? 26 : 14,
            spreadRadius: _pressed ? 2 : 0,
          ),
        ],
      ),
      child: FilledButton.icon(
        onPressed: () {
          setState(() => _pressed = true);
          Future<void>.delayed(const Duration(milliseconds: 160), () {
            if (mounted) setState(() => _pressed = false);
          });
          widget.onPressed();
        },
        icon: Icon(widget.icon, size: 18),
        label: Text(widget.label),
        style: FilledButton.styleFrom(
          backgroundColor: AppTheme.ink,
          foregroundColor: AppTheme.lime,
          textStyle: const TextStyle(fontWeight: FontWeight.w900),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
