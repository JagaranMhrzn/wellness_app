import 'package:flutter/material.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

import '../../../../core/config/routes/route_name.dart';

class _QuoteCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFF1E1E1E)),
      ),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "\"Your wellness is an investment, not an expense.\"",
            style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
          ),
          Text(
            "- Author Name",
            style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tileColor = const Color(0xFF1E1E1E);
    final textColor = Colors.white;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          automaticallyImplyLeading: false,
          title: const Text(
            'Explore',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white10,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?img=3', // Example avatar
                ),
              ),
            ).onTap(() {
              Navigator.of(context).pushNamed(RouteName.profileScreenRoute);
            }),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              // Search bar
              // Container(
              //   height: 44,
              //   decoration: BoxDecoration(
              //     color: tileColor,
              //     borderRadius: BorderRadius.circular(12),
              //   ),
              //   padding: const EdgeInsets.symmetric(horizontal: 12),
              //   child: const Row(
              //     children: [
              //       Icon(Icons.search, color: Colors.grey),
              //       SizedBox(width: 8),
              //       Expanded(
              //         child: TextField(
              //           style: TextStyle(color: Colors.white),
              //           decoration: InputDecoration(
              //             hintText: 'Search topics',
              //             hintStyle: TextStyle(color: Colors.grey),
              //             border: InputBorder.none,
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              //
              // const SizedBox(height: 16),

              // // Unlock all topics
              // Container(
              //   decoration: BoxDecoration(
              //     color: tileColor,
              //     borderRadius: BorderRadius.circular(16),
              //   ),
              //   padding: const EdgeInsets.all(16),
              //   child: const Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text("Unlock all topics",
              //           style: TextStyle(
              //               color: Colors.white,
              //               fontWeight: FontWeight.bold,
              //               fontSize: 16)),
              //       SizedBox(height: 4),
              //       Text(
              //         "Browse topics and follow them to customize your feed",
              //         style: TextStyle(color: Colors.white70, fontSize: 14),
              //       )
              //     ],
              //   ),
              // ),
              //
              // const SizedBox(height: 24),

              // Shortcuts
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.8,
                children: [
                  _buildShortcutTile(
                    "My favorites",
                    Icons.favorite_border,
                    tileColor,
                    context,
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pushNamed(RouteName.favoriteQuotesScreenRoute);
                    },
                  ),
                  _buildShortcutTile(
                    "Remind Me",
                    Icons.notifications_none_outlined,
                    tileColor,
                    context,
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pushNamed(RouteName.notificationReminderScreenRoute);
                    },
                  ),
                  // _buildShortcutTile("My own quotes", Icons.edit, tileColor),
                  // _buildShortcutTile("Recent quotes", Icons.history, tileColor, locked: true),
                ],
              ),

              const SizedBox(height: 24),
              const Text(
                "Today's Quotes",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 16),
              _QuoteCard(),
              const SizedBox(height: 24),
              const Text(
                "Quotes",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 16),

              // Most popular list
              _buildTopicTile(
                "Feeling blessed",
                Icons.wb_sunny_outlined,
                context,
              ),
              _buildTopicTile("Pride Month", Icons.favorite_outline, context),
              _buildTopicTile("Self-worth", Icons.star_border, context),
              _buildTopicTile("Love", Icons.favorite, context),
              const SizedBox(height: 24),
              const Text(
                "Health Tips",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 16),

              // Most popular list
              _buildTopicTile(
                "Breathe to Reset",
                Icons.wb_sunny_outlined,
                context,
              ),
              _buildTopicTile(
                "Protect Your Peace",
                Icons.favorite_outline,
                context,
              ),
              _buildTopicTile(
                "Morning Stretch Routine",
                Icons.star_border,
                context,
              ),
              _buildTopicTile("Boost Your Immunity", Icons.favorite, context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShortcutTile(
    String title,
    IconData icon,
    Color bgColor,
    BuildContext context, {
    bool locked = false,
    Function? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          if (locked)
            const Icon(Icons.lock_outline, color: Colors.white54, size: 18),
        ],
      ),
    ).onTap(() => onTap!());
  }

  Widget _buildTopicTile(
    String title,
    IconData icon,
    BuildContext context, {
    bool locked = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          Icon(
            locked ? Icons.lock_outline : Icons.chevron_right,
            color: Colors.white54,
          ),
        ],
      ),
    ).onTap(() {
      Navigator.of(context).pushNamed(RouteName.quotesScreenRoute);
    });
  }
}
