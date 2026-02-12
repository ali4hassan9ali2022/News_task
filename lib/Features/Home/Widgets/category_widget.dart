import 'package:flutter/material.dart';
import 'package:news/Models/category_model.dart';

class CategoryWidgetRight extends StatelessWidget {
  const CategoryWidgetRight({
    super.key,
    required this.category,
    required this.isDark,
  });
  final CategoryModel category;
  final bool isDark;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 194,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: isDark ? Colors.white : Color(0xff1c1c1c),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 4,
            child: Image.asset(category.image, fit: BoxFit.cover),
          ),
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.only(top: 24, bottom: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      category.title,
                      maxLines: 2,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.black : Colors.white,
                      ),
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                          top: 8,
                          bottom: 8,
                          left: 16,
                          right: 50,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xff8f8f8f),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          category.viewAll,
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                      Positioned(
                        right: -4,
                        top: -4,
                        child: IconButton.filled(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark
                                ? Colors.black
                                : Colors.white,
                            foregroundColor: isDark
                                ? Colors.white
                                : Colors.black,
                          ),
                          onPressed: () {},
                          icon: Icon(Icons.arrow_forward_ios, size: 18),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryWidgetLeft extends StatelessWidget {
  const CategoryWidgetLeft({
    super.key,
    required this.category,
    required this.isDark,
  });
  final CategoryModel category;
  final bool isDark;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 194,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: isDark ? Colors.white : Color(0xff1c1c1c),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(left: 8, top: 40, bottom: 16),
              child: Column(
                children: [
                  Text(
                    category.title,
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.black : Colors.white,
                    ),
                  ),
                  SizedBox(height: 40),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                          top: 8,
                          bottom: 8,
                          left: 50,
                          right: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xff8f8f8f),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          category.viewAll,
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                      Positioned(
                        left: -4,
                        top: -4,
                        child: IconButton.filled(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark
                                ? Colors.black
                                : Colors.white,
                            foregroundColor: isDark
                                ? Colors.white
                                : Colors.black,
                          ),
                          onPressed: () {},
                          icon: Icon(Icons.arrow_back_ios, size: 18),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Image.asset(category.image, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
