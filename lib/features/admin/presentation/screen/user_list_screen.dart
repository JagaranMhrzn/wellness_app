import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> users;

  const UserListScreen({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Users')),
      body: users.isEmpty
          ? const Center(child: Text('No User Found'))
          : ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              itemBuilder: (ctx, i) {
                Map<String, dynamic> user = users[i];
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: const Color(0xFF1F1F1F),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Icon(Icons.verified_user, size: 42.w),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 8,
                          children: [
                            Text('${user['name']}'),
                            Text('Role: ${user['userRole']}'),
                            Text('Email: ${user['email']}'),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: Icon(
                          Icons.notification_add_outlined,
                          size: 24.w,
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (ctx, i) {
                return 12.verticalSpace;
              },
              itemCount: users.length,
            ),
    );
  }
}
