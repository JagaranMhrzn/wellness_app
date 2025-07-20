import 'package:flutter/material.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Function onTap;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 24),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: theme.textTheme.labelMedium!.copyWith(
            color: Colors.grey.shade400,
          ),
        ),
      ],
    ).onTap(() => onTap());
  }
}
