import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wellness_app/common/widget/svg_assets_widget.dart';
import 'package:wellness_app/core/constants/assets_source.dart';
import 'package:wellness_app/core/constants/default_values.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

import '../../../../common/widget/action_button.dart';
import '../../../../core/config/routes/route_name.dart';
import '../widget/admin_dashboard_item_widget.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Dashboard'),
          leading: const Icon(Icons.arrow_back_ios, color: Colors.white).onTap(
            () {
              Navigator.of(context).pop();
            },
          ),
        ),
        body: Column(
          spacing: 16,
          children: [
            TotalUsersCard(),
            AdminDashboardItemWidget(
              title: 'Total Category',
              value: '100',
              buttonTitle: 'Add New',
              onTap: () {},
              onTapToButton: () {
                Navigator.of(
                  context,
                ).pushNamed(RouteName.categoryAddScreenRoute);
              },
            ),
            AdminDashboardItemWidget(
              title: 'Total Quotes',
              value: '200',
              buttonTitle: 'Add New',
              onTap: () {},
              onTapToButton: () {
                Navigator.of(context).pushNamed(RouteName.quotesAddScreenRoute);
              },
            ),
            AdminDashboardItemWidget(
              title: 'Total Health Tips',
              value: '50',
              buttonTitle: 'Add New',
              onTap: () {},
              onTapToButton: () {
                Navigator.of(
                  context,
                ).pushNamed(RouteName.addHealthTipsScreenRoute);
              },
            ),
          ],
        ).padHorizontal(horizontal: kDefault8HorizontalSpace).padVertical(),
      ),
    );
  }
}

class TotalUsersCard extends StatefulWidget {
  @override
  _TotalUsersCardState createState() => _TotalUsersCardState();
}

class _TotalUsersCardState extends State<TotalUsersCard> {
  int userCount = 0;

  @override
  void initState() {
    super.initState();
    fetchUserCount();
  }

  Future<void> fetchUserCount() async {
    // Firebase Auth doesn't directly provide a user list.
    // You usually get user count from Firebase Admin SDK via cloud functions.
    // For now, this is a placeholder:
    setState(() {
      userCount =
          1488888; // Replace with real count from a backend API or Firestore collection
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Illustration
            SvgAssetsWidget(
              svgPath: AssetsSource.svgAssetsSource.userGroupSvg,
              height: 80,
            ),
            // Info Text
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Total Users',
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(
                  '$userCount',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
