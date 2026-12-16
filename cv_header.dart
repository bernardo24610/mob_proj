import 'package:flutter/material.dart';

/// Colors shared with the PDF so both look the same.
class CvColors {
  static const primary = Color(0xFF1F3A5F);
  static const accent = Color(0xFFE8EEF6);
  static const text = Color(0xFF1B1B1B);
  static const muted = Color(0xFF6B7280);
  static const border = Color(0xFFD5DCE6);
}

class CvHeader extends StatelessWidget {
  final String name;
  final String subtitle;

  const CvHeader({super.key, required this.name, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: const BoxDecoration(
        color: CvColors.primary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Long names wrap to a new line instead of overflowing.
          Text(
            name,
            softWrap: true,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            softWrap: true,
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
