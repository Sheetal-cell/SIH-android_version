import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ComplaintPinWidget extends StatelessWidget {
  final Map<String, dynamic> complaint;
  final VoidCallback onTap;

  const ComplaintPinWidget({
    Key? key,
    required this.complaint,
    required this.onTap,
  }) : super(key: key);

  Color _getPriorityColor() {
    final severity = (complaint['severity'] as String).toLowerCase();
    switch (severity) {
      case 'high':
      case 'urgent':
        return AppTheme.lightTheme.colorScheme.error;
      case 'medium':
      case 'moderate':
        return AppTheme.lightTheme.colorScheme.tertiary;
      case 'low':
        return AppTheme.lightTheme.colorScheme.secondaryContainer;
      default:
        return AppTheme.lightTheme.colorScheme.outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 8.w,
        height: 8.w,
        decoration: BoxDecoration(
          color: _getPriorityColor(),
          shape: BoxShape.circle,
          border: Border.all(
            color: AppTheme.lightTheme.colorScheme.surface,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: CustomIconWidget(
            iconName: _getIconName(),
            color: AppTheme.lightTheme.colorScheme.onError,
            size: 4.w,
          ),
        ),
      ),
    );
  }

  String _getIconName() {
    final category = (complaint['category'] as String).toLowerCase();
    switch (category) {
      case 'pothole':
        return 'construction';
      case 'streetlight':
        return 'lightbulb';
      case 'dustbin':
        return 'delete';
      case 'water':
        return 'water_drop';
      case 'drainage':
        return 'water';
      default:
        return 'report_problem';
    }
  }
}
