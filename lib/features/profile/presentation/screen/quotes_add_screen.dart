import 'package:flutter/material.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

import 'category_add_screen.dart';

class QuotesAddScreen extends StatefulWidget {
  const QuotesAddScreen({super.key});

  @override
  State<QuotesAddScreen> createState() => _QuotesAddScreenState();
}

class _QuotesAddScreenState extends State<QuotesAddScreen> {
  CategoryType _selectedType = CategoryType.quotes;

  @override
  Widget build(BuildContext context) {
    final baseTextStyle = TextStyle(color: Colors.white);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Quote')),
      body: SingleChildScrollView(
        child:
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Select Category:",
                    style: baseTextStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  DropdownButtonFormField<CategoryType>(
                    value: _selectedType,
                    onChanged: (CategoryType? newValue) {
                      setState(() {
                        _selectedType = newValue!;
                      });
                    },
                    items: CategoryType.values.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(
                          type == CategoryType.quotes ? 'Quotes' : 'Health',
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    }).toList(),
                    dropdownColor: const Color(0xFF1E1E1E),
                    iconEnabledColor: Colors.white,
                  ),
                  Text(
                    "Author Name:",
                    style: baseTextStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    decoration: const InputDecoration(hintText: 'Author Name'),
                  ),

                  Text(
                    "Quote:",
                    style: baseTextStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    maxLines: 7,
                    textInputAction: TextInputAction.newline,
                    decoration: const InputDecoration(
                      hintText: 'Write a quote',
                    ),
                  ),
                ],
              ),
            ).padVertical().padBottom(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
      ),
      bottomSheet: SizedBox(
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
          onPressed: () {},
          child: const Text("Save", style: TextStyle(color: Colors.white)),
        ),
      ).padHorizontal().padVertical(),
    );
  }
}
