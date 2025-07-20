import 'package:flutter/material.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

import '../../../../common/widget/action_button.dart';

class AdminDashboardItemWidget extends StatelessWidget {
  final String title;
  final String value;
  final String buttonTitle;
  final Function onTap;
  final Function onTapToButton;

  const AdminDashboardItemWidget({
    super.key,
    required this.title,
    required this.value,
    required this.buttonTitle,
    required this.onTap,
    required this.onTapToButton,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF1F1F1F),
      ),
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.labelLarge!.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: theme.textTheme.headlineMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          ActionButton(
            icon: Icons.add,
            label: buttonTitle,
            onTap: () => onTapToButton(),
          ),
        ],
      ),
    ).onTap(() => onTap());
  }
}
