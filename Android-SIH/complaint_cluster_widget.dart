import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class ComplaintClusterWidget extends StatelessWidget {
  final int complaintCount;
  final String severity;
  final VoidCallback onTap;

  const ComplaintClusterWidget({
    Key? key,
    required this.complaintCount,
    required this.severity,
    required this.onTap,
  }) : super(key: key);

  Color _getClusterColor() {
    switch (severity.toLowerCase()) {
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
        width: 12.w,
        height: 12.w,
        decoration: BoxDecoration(
          color: _getClusterColor(),
          shape: BoxShape.circle,
          border: Border.all(
            color: AppTheme.lightTheme.colorScheme.surface,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            complaintCount > 99 ? '99+' : complaintCount.toString(),
            style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onError,
              fontWeight: FontWeight.bold,
              fontSize: complaintCount > 99 ? 10.sp : 12.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
