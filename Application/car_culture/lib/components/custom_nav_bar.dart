import 'package:flutter/material.dart';
import 'package:car_culture/pages/create_post_page.dart';
import 'package:car_culture/pages/profile_page.dart';
import 'package:car_culture/components/fade_page_route.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    return Container(
      height: 65 + bottomPadding,
      padding: EdgeInsets.only(bottom: bottomPadding),
      decoration: BoxDecoration(
        color: Colors.black,
        border: const Border(top: BorderSide(color: Color(0xFFD6B05C), width: 1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavBarItem(icon: Icons.home, label: 'Home', onTap: () {}),
          _NavBarItem(icon: Icons.map, label: 'Map', onTap: () {}),
          _NavBarItem(
            icon: Icons.add_box,
            label: 'Post',
            onTap: () {
              Navigator.of(context).push(
                FadePageRoute(page: const CreatePostPage()),
              );
            },
          ),
          _NavBarItem(icon: Icons.leaderboard, label: 'Ranking', onTap: () {}),
          _NavBarItem(
            icon: Icons.person,
            label: 'Profile',
            onTap: () {
              Navigator.of(context).push(
                FadePageRoute(page: const ProfilePage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Color(0xFFD6B05C), size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontFamily: 'BunkenTechSans',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
