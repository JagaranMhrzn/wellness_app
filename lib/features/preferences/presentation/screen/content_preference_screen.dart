import 'package:flutter/material.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

import '../../../../core/config/routes/route_name.dart';

class ContentPreferencesScreen extends StatefulWidget {
  const ContentPreferencesScreen({super.key});

  @override
  State<ContentPreferencesScreen> createState() =>
      _ContentPreferencesScreenState();
}

class _ContentPreferencesScreenState extends State<ContentPreferencesScreen> {
  final List<String> topics = [
    'Hard times',
    'Working out',
    'Productivity',
    'Self-esteem',
    'Achieving goals',
    'Inspiration',
    'Letting go',
    'Love',
    'Relationships',
    'Faith & Spirituality',
    'Positive thinking',
    'Stress & Anxiety',
  ];

  final Set<String> selectedTopics = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios).onTap(() {
          Navigator.of(context).pop();
        }),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 12,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Select all topics that motivates you',
              style: TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                primary: false,
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 3,
                children: topics.map((topic) {
                  final isSelected = selectedTopics.contains(topic);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        isSelected
                            ? selectedTopics.remove(topic)
                            : selectedTopics.add(topic);
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF1E1E1E),
                        border: Border.all(
                          color: const Color(0xFF1E1E1E),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        topic,
                        style: TextStyle(
                          fontSize: 16,
                          color: isSelected ? Colors.black : Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E1E1E),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pushNamed(RouteName.exploreScreenRoute);
            },
            child: const Text("Save", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
