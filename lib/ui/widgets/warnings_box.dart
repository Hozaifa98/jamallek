import 'package:flutter/material.dart';

import '../theme.dart';

/// صندوق التحذيرات: مش اختياري في أي وصفة فيها حاجة بتحرق أو بتهيّج.
class WarningsBox extends StatelessWidget {
  final List<String> warnings;

  const WarningsBox({super.key, required this.warnings});

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();
    final p = Palette.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.warnBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.warnInk.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, size: 20, color: p.warnInk),
              const SizedBox(width: 6),
              Text('خدي بالك',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: p.warnInk)),
            ],
          ),
          const SizedBox(height: 8),
          ...warnings.map(
            (w) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7, left: 8),
                    child: SizedBox(
                      width: 5,
                      height: 5,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                            color: p.warnInk, shape: BoxShape.circle),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(w,
                        style: TextStyle(
                            fontSize: 13.5, color: p.warnInk, height: 1.6)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SafetyNote extends StatelessWidget {
  final String text;

  const SafetyNote({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: p.softBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: p.line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 16, color: p.softInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: TextStyle(
                    fontSize: 12.5, color: p.softInk, height: 1.6)),
          ),
        ],
      ),
    );
  }
}
