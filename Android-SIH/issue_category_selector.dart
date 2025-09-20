import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IssueCategorySelector extends StatefulWidget {
  final String? selectedCategory;
  final Function(String) onCategorySelected;

  const IssueCategorySelector({
    Key? key,
    this.selectedCategory,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  State<IssueCategorySelector> createState() => _IssueCategorySelectorState();
}

class _IssueCategorySelectorState extends State<IssueCategorySelector> {
  final List<Map<String, dynamic>> categories = [
    {
      'id': 'potholes',
      'name': 'Potholes',
      'icon': 'construction',
      'color': AppTheme.lightTheme.colorScheme.error,
    },
    {
      'id': 'street_lights',
      'name': 'Street Lights',
      'icon': 'lightbulb',
      'color': AppTheme.lightTheme.colorScheme.tertiary,
    },
    {
      'id': 'waste',
      'name': 'Waste',
      'icon': 'delete',
      'color': AppTheme.lightTheme.colorScheme.secondary,
    },
    {
      'id': 'water',
      'name': 'Water',
      'icon': 'water_drop',
      'color': Colors.blue,
    },
    {
      'id': 'others',
      'name': 'Others',
      'icon': 'more_horiz',
      'color': AppTheme.lightTheme.colorScheme.onSurfaceVariant,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Issue Category *',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        SizedBox(
          height: 6.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) => SizedBox(width: 2.w),
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = widget.selectedCategory == category['id'];

              return GestureDetector(
                onTap: () => widget.onCategorySelected(category['id']),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? category['color'].withValues(alpha: 0.1)
                        : AppTheme.lightTheme.colorScheme.surface,
                    border: Border.all(
                      color: isSelected
                          ? category['color']
                          : AppTheme.lightTheme.colorScheme.outline,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: category['icon'],
                        color: isSelected
                            ? category['color']
                            : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        size: 20,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        category['name'],
                        style:
                            AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                          color: isSelected
                              ? category['color']
                              : AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
