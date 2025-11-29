import 'package:flutter/material.dart';

class BruMasjidHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onLocationTap;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onSecurityTap;
  final VoidCallback? onThemeTap;
  final VoidCallback? onLanguageTap;

  const BruMasjidHeader({
    super.key,
    this.title = 'BruMasjid',
    this.onLocationTap,
    this.onNotificationsTap,
    this.onSecurityTap,
    this.onThemeTap,
    this.onLanguageTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: const Color(0xFF041C2F), // dark teal like Base44
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          // BruMasjid logo placeholder
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            alignment: Alignment.center,
            child: const Text(
              'BM',
              style: TextStyle(
                color: Color(0xFF0B7A5C),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Powered by Masjid AI placeholder
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF6E3FF3),
                  Color(0xFFB832D1),
                ],
              ),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: 20,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: onLocationTap,
            icon: const Icon(Icons.near_me_outlined),
          ),
          IconButton(
            onPressed: onNotificationsTap,
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            onPressed: onSecurityTap,
            icon: const Icon(Icons.shield_outlined),
          ),
          IconButton(
            onPressed: onThemeTap,
            icon: const Icon(Icons.wb_sunny_outlined),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onLanguageTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.tealAccent),
              ),
              child: const Text(
                'BM',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
