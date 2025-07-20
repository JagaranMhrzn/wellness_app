import 'package:flutter/material.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

class NotificationReminderScreen extends StatefulWidget {
  const NotificationReminderScreen({super.key});

  @override
  State<NotificationReminderScreen> createState() =>
      _NotificationReminderScreenState();
}

class _NotificationReminderScreenState
    extends State<NotificationReminderScreen> {
  int frequency = 10;
  TimeOfDay startTime = const TimeOfDay(hour: 8, minute: 0);
  TimeOfDay endTime = const TimeOfDay(hour: 20, minute: 0);

  Future<void> _pickTime({required bool isStart}) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStart ? startTime : endTime,
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startTime = picked;
        } else {
          endTime = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final isDark = theme.brightness == Brightness.dark;
    final textColor = Colors.white;
    final secondaryColor = Colors.white30;

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back_ios, color: Colors.white).onTap(
          () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 18,
          children: [

            Text(
              'Get quotes throughout the day',
              style: TextStyle(fontSize: 28),
            ),

            Text(
              'Small doses of motivation can make a big difference in your life',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 4),
            // 🔔 Notification preview
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(Icons.format_quote, color: textColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'One day, you’ll be at the place you always wanted to be.',
                      style: TextStyle(color: textColor, fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),

            // 🔁 Frequency selector
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Daily', style: TextStyle(color: textColor)),
                  Row(
                    children: [
                      _circleButton(Icons.remove, () {
                        if (frequency > 1) setState(() => frequency--);
                      }),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          '$frequency x',
                          style: TextStyle(color: textColor),
                        ),
                      ),
                      _circleButton(Icons.add, () {
                        setState(() => frequency++);
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // 🕒 Start & End time pickers
            _timeRow(
              'Start at',
              startTime,
              () => _pickTime(isStart: true),
              textColor,
            ),
            _timeRow(
              'End at',
              endTime,
              () => _pickTime(isStart: false),
              textColor,
            ),
          ],
        ),
      ),
      bottomSheet: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1E1E1E),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Text(
            'Allow and Save',
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ).padHorizontal(),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      child: CircleAvatar(
        backgroundColor: const Color(0xFF1E1E1E),
        radius: 18,
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _timeRow(
    String label,
    TimeOfDay time,
    VoidCallback onTap,
    Color textColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: textColor)),
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              time.format(context),
              style: TextStyle(fontSize: 16, color: textColor),
            ),
          ),
        ),
      ],
    );
  }
}
