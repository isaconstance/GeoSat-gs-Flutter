import 'package:flutter/material.dart';

class AlertCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String level;
  final Color levelColor;
  final String time;

  const AlertCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.level,
    required this.levelColor,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: iconColor,
            size: 36,
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Nível: $level',
                  style: TextStyle(
                    color: levelColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          Text(
            time,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(width: 8),

          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}