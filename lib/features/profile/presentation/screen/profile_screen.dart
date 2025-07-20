import 'package:flutter/material.dart';
import 'package:wellness_app/core/config/routes/route_name.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final Color cardColor = const Color(0xFF1E1E1E);
  final Color iconColor = Colors.white;

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget buildItem(String title, IconData icon, BuildContext context) {
    return Card(
      color: cardColor,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.white,
        ),
        onTap: () {
          Navigator.of(context).pushNamed(RouteName.adminDashboardScreenRoute);
        },
      ),
    ).onTap(() {
      Navigator.of(context).pushNamed(RouteName.adminDashboardScreenRoute);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.black,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.white).onTap(
          () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          // 👤 Profile Header
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            color: const Color(0xFF1E1E1E),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/150?img=3', // Replace with actual image
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'John Doe',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'john.doe@example.com',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          // buildSectionTitle('Premium'),
          // buildItem('Manage subscription', Icons.emoji_events),
          buildSectionTitle('Make it yours'),
          // buildItem('Add Siri Shortcuts', Icons.record_voice_over),
          buildItem('Content preferences', Icons.menu_book, context),

          // buildItem('Gender identity', Icons.transgender),
          // buildItem('Muted content', Icons.volume_off),

          // buildItem('Name', Icons.person_outline),
          buildSectionTitle('Account'),
          buildItem('Theme', Icons.mode_edit_outlined, context),
          buildItem('Forgot Password', Icons.password_outlined, context),
          buildItem('Logout', Icons.login, context),

          // buildSectionTitle('Support us'),
          // buildItem('Share Motivation', Icons.share),
        ],
      ),
    );
  }
}
