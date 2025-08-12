import 'package:flutter/material.dart';

import '../../../constants.dart';

class LevelDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool withTopSpacing;
  final Color? iconColor;

  const LevelDetailRow({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.withTopSpacing = true,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: withTopSpacing ? 16 : 4, bottom: 4),
      child:  Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: iconColor ?? primaryColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
