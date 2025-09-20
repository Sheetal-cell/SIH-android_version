import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class StatusTimelineWidget extends StatelessWidget {
  final List<Map<String, dynamic>> statusHistory;
  final String currentStatus;

  const StatusTimelineWidget({
    Key? key,
    required this.statusHistory,
    required this.currentStatus,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'timeline',
                size: 20,
                color: AppTheme.lightTheme.primaryColor,
              ),
              SizedBox(width: 2.w),
              Text(
                'Status Timeline',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.primaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: statusHistory.length,
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemBuilder: (context, index) {
              final status = statusHistory[index];
              final isCompleted =
                  _isStatusCompleted(status['status'] as String);
              final isCurrent = status['status'] == currentStatus;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 6.w,
                        height: 6.w,
                        decoration: BoxDecoration(
                          color: isCompleted || isCurrent
                              ? _getStatusColor(status['status'] as String)
                              : AppTheme.lightTheme.colorScheme.outline,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isCompleted || isCurrent
                                ? _getStatusColor(status['status'] as String)
                                : AppTheme.lightTheme.colorScheme.outline,
                            width: 2,
                          ),
                        ),
                        child: isCompleted
                            ? Center(
                                child: CustomIconWidget(
                                  iconName: 'check',
                                  size: 12,
                                  color: Colors.white,
                                ),
                              )
                            : null,
                      ),
                      if (index < statusHistory.length - 1)
                        Container(
                          width: 2,
                          height: 4.h,
                          color: isCompleted
                              ? _getStatusColor(status['status'] as String)
                              : AppTheme.lightTheme.colorScheme.outline,
                        ),
                    ],
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getStatusDisplayName(status['status'] as String),
                          style: AppTheme.lightTheme.textTheme.titleSmall
                              ?.copyWith(
                            color: isCompleted || isCurrent
                                ? AppTheme.lightTheme.colorScheme.onSurface
                                : AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                            fontWeight:
                                isCurrent ? FontWeight.w600 : FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          status['timestamp'] as String,
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        if (status['description'] != null) ...[
                          SizedBox(height: 0.5.h),
                          Text(
                            status['description'] as String,
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                        if (status['estimatedCompletion'] != null) ...[
                          SizedBox(height: 0.5.h),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color: AppTheme
                                  .lightTheme.colorScheme.primaryContainer
                                  .withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'Est. completion: ${status['estimatedCompletion']}',
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme.lightTheme.primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  bool _isStatusCompleted(String status) {
    const completedStatuses = ['submitted', 'acknowledged', 'assigned'];
    return completedStatuses.contains(status.toLowerCase());
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return AppTheme.lightTheme.colorScheme.secondary;
      case 'acknowledged':
        return AppTheme.warningLight;
      case 'assigned':
        return AppTheme.warningLight;
      case 'in_progress':
        return AppTheme.warningLight;
      case 'resolved':
        return AppTheme.successLight;
      case 'closed':
        return AppTheme.successLight;
      case 'rejected':
        return AppTheme.errorLight;
      default:
        return AppTheme.lightTheme.colorScheme.onSurfaceVariant;
    }
  }

  String _getStatusDisplayName(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return 'Complaint Submitted';
      case 'acknowledged':
        return 'Acknowledged by Authority';
      case 'assigned':
        return 'Assigned to Team';
      case 'in_progress':
        return 'Work in Progress';
      case 'resolved':
        return 'Issue Resolved';
      case 'closed':
        return 'Complaint Closed';
      case 'rejected':
        return 'Complaint Rejected';
      default:
        return status;
    }
  }
}
