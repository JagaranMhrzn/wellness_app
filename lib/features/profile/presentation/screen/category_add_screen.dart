import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wellness_app/core/utils/extension/widget_extension.dart';

import '../../../../core/config/routes/route_name.dart';

enum CategoryType { quotes, health }

class Category {
  final String name;
  final CategoryType type;
  final File? image;

  Category({required this.name, required this.type, this.image});
}

class CategoryAddScreen extends StatefulWidget {
  final bool isDark;
  final void Function(bool) onToggleTheme;

  const CategoryAddScreen({required this.isDark, required this.onToggleTheme});

  @override
  State<CategoryAddScreen> createState() => _CategoryAddScreenState();
}

class _CategoryAddScreenState extends State<CategoryAddScreen> {
  final TextEditingController _controller = TextEditingController();
  CategoryType _selectedType = CategoryType.quotes;
  File? _pickedImage;
  final List<Category> _categories = [];

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final result = await picker.pickImage(source: ImageSource.gallery);
    if (result != null) {
      setState(() {
        _pickedImage = File(result.path);
      });
    }
  }

  void _addCategory() {
    if (_controller.text.trim().isEmpty) return;

    final category = Category(
      name: _controller.text.trim(),
      type: _selectedType,
      image: _pickedImage,
    );

    setState(() {
      _categories.add(category);
      _controller.clear();
      _pickedImage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    const borderColor = Color(0xFF1E1E1E);
    final baseTextStyle = TextStyle(
      color: widget.isDark ? Colors.white : Colors.black,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Add Category')),
      body: SingleChildScrollView(
        child:
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Category Name:",
                    style: baseTextStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Category Name',
                    ),
                  ),

                  Text(
                    "Category Type:",
                    style: baseTextStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: CategoryType.values.map((type) {
                      final isSelected = _selectedType == type;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedType = type),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? borderColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: borderColor),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Radio<CategoryType>(
                                  value: type,
                                  groupValue: _selectedType,
                                  onChanged: (val) =>
                                      setState(() => _selectedType = val!),
                                  activeColor: Colors.white,
                                  fillColor: MaterialStateProperty.all(
                                    Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  type == CategoryType.quotes
                                      ? "Quotes"
                                      : "Health",
                                  style: baseTextStyle,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  Text(
                    "Choose image for category:",
                    style: baseTextStyle.copyWith(fontWeight: FontWeight.bold),
                  ),

                  GestureDetector(
                    onTap: _pickImage,
                    child: DottedBorder(
                      options: RectDottedBorderOptions(
                        color: Colors.white,
                        strokeWidth: 1,

                        dashPattern: const [6, 4],
                      ),
                      child: Container(
                        height: 120,
                        alignment: Alignment.center,
                        child: _pickedImage == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.image, size: 32),
                                  const SizedBox(height: 12),
                                  Text("Tap to choose image"),
                                ],
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  _pickedImage!,
                                  height: 100,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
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
          child: const Text(
            "Save",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ).padHorizontal().padVertical(),
    );
  }
}
