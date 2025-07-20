import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

class FavoriteQuoteScreen extends StatelessWidget {
  const FavoriteQuoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Quotes'),
        leading: const Icon(Icons.arrow_back_ios, color: Colors.white).onTap(
          () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: ListView.separated(
        primary: false,
        padding: EdgeInsets.symmetric(horizontal: 12),
        itemBuilder: (ctx, index) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.format_quote, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'One day, you’ll be at the place you always wanted to be.',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (ctx, index) => 12.verticalSpace,
        itemCount: 30,
      ),
    );
  }
}
