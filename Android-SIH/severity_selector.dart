import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SeveritySelector extends StatefulWidget {
  final String? selectedSeverity;
  final Function(String) onSeveritySelected;

  const SeveritySelector({
    Key? key,
    this.selectedSeverity,
    required this.onSeveritySelected,
  }) : super(key: key);

  @override
  State<SeveritySelector> createState() => _SeveritySelectorState();
}

class _SeveritySelectorState extends State<SeveritySelector> {
  final List<Map<String, dynamic>> severityLevels = [
    {
      'id': 'low',
      'name': 'Low',
      'description': 'Minor inconvenience, can wait',
      'color': AppTheme.lightTheme.colorScheme.secondaryContainer,
      'icon': 'info',
    },
    {
      'id': 'medium',
      'name': 'Medium',
      'description': 'Moderate impact, needs attention',
      'color': AppTheme.lightTheme.colorScheme.tertiary,
      'icon': 'warning',
    },
    {
      'id': 'high',
      'name': 'High',
      'description': 'Urgent, safety concern',
      'color': AppTheme.lightTheme.colorScheme.error,
      'icon': 'error',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Severity Level *',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          'Help us prioritize your complaint by selecting the appropriate severity level.',
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 2.h),
        ...severityLevels.map((severity) {
          final isSelected = widget.selectedSeverity == severity['id'];

          return GestureDetector(
            onTap: () => widget.onSeveritySelected(severity['id']),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(bottom: 2.h),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: isSelected
                    ? severity['color'].withValues(alpha: 0.1)
                    : AppTheme.lightTheme.colorScheme.surface,
                border: Border.all(
                  color: isSelected
                      ? severity['color']
                      : AppTheme.lightTheme.colorScheme.outline,
                  width: isSelected ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: severity['color'].withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: CustomIconWidget(
                      iconName: severity['icon'],
                      color: severity['color'],
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          severity['name'],
                          style: AppTheme.lightTheme.textTheme.titleSmall
                              ?.copyWith(
                            color: isSelected
                                ? severity['color']
                                : AppTheme.lightTheme.colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          severity['description'],
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isSelected)
                    CustomIconWidget(
                      iconName: 'check_circle',
                      color: severity['color'],
                      size: 24,
                    ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
