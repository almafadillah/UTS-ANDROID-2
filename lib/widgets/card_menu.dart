import 'package:flutter/material.dart';

class CardMenu extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  /// ✅ TAMBAHAN
  final Color textColor;
  final Color iconColor;
  final Color backgroundColor;

  const CardMenu({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,

    /// ✅ DEFAULT
    this.textColor = Colors.black,
    this.iconColor = Colors.black,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 32,
              color: iconColor,
            ),

            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}