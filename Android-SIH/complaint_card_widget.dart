import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ComplaintCardWidget extends StatelessWidget {
  final Map<String, dynamic> complaint;
  final VoidCallback? onTap;
  final VoidCallback? onShare;
  final VoidCallback? onEdit;
  final VoidCallback? onRate;
  final VoidCallback? onDelete;
  final VoidCallback? onSetReminder;
  final VoidCallback? onShareWithFriends;
  final VoidCallback? onContactSupport;

  const ComplaintCardWidget({
    Key? key,
    required this.complaint,
    this.onTap,
    this.onShare,
    this.onEdit,
    this.onRate,
    this.onDelete,
    this.onSetReminder,
    this.onShareWithFriends,
    this.onContactSupport,
  }) : super(key: key);

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
        return AppTheme.successLight;
      case 'in progress':
        return AppTheme.warningLight;
      case 'submitted':
        return AppTheme.secondaryLight;
      default:
        return AppTheme.neutralLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    final String status = complaint['status'] ?? 'Submitted';
    final String title = complaint['title'] ?? 'Unknown Issue';
    final String location = complaint['location'] ?? 'Unknown Location';
    final String trackingNumber = complaint['trackingNumber'] ?? 'N/A';
    final String imageUrl = complaint['imageUrl'] ?? '';
    final DateTime submissionDate =
        complaint['submissionDate'] ?? DateTime.now();
    final bool isDraft = status.toLowerCase() == 'draft';

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Slidable(
        key: ValueKey(complaint['id']),
        startActionPane: ActionPane(
          motion: const ScrollMotion(),
          children: [
            if (onShare != null)
              SlidableAction(
                onPressed: (_) => onShare!(),
                backgroundColor: AppTheme.secondaryLight,
                foregroundColor: Colors.white,
                icon: Icons.share,
                label: 'Share',
              ),
            if (status.toLowerCase() == 'submitted' && onEdit != null)
              SlidableAction(
                onPressed: (_) => onEdit!(),
                backgroundColor: AppTheme.warningLight,
                foregroundColor: Colors.white,
                icon: Icons.edit,
                label: 'Edit',
              ),
            if (status.toLowerCase() == 'resolved' && onRate != null)
              SlidableAction(
                onPressed: (_) => onRate!(),
                backgroundColor: AppTheme.successLight,
                foregroundColor: Colors.white,
                icon: Icons.star,
                label: 'Rate',
              ),
          ],
        ),
        endActionPane: isDraft
            ? ActionPane(
                motion: const ScrollMotion(),
                children: [
                  if (onDelete != null)
                    SlidableAction(
                      onPressed: (_) => onDelete!(),
                      backgroundColor: AppTheme.errorLight,
                      foregroundColor: Colors.white,
                      icon: Icons.delete,
                      label: 'Delete',
                    ),
                ],
              )
            : null,
        child: GestureDetector(
          onTap: onTap,
          onLongPress: () => _showContextMenu(context),
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Thumbnail Image
                      Container(
                        width: 15.w,
                        height: 15.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppTheme.lightTheme.colorScheme.surface,
                        ),
                        child: imageUrl.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CustomImageWidget(
                                  imageUrl: imageUrl,
                                  width: 15.w,
                                  height: 15.w,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Center(
                                child: CustomIconWidget(
                                  iconName: 'image',
                                  color: AppTheme.neutralLight,
                                  size: 6.w,
                                ),
                              ),
                      ),
                      SizedBox(width: 3.w),
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    title,
                                    style: AppTheme
                                        .lightTheme.textTheme.titleMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.w, vertical: 0.5.h),
                                  decoration: BoxDecoration(
                                    color: _getStatusColor(status)
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: _getStatusColor(status),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    status,
                                    style: AppTheme
                                        .lightTheme.textTheme.labelSmall
                                        ?.copyWith(
                                      color: _getStatusColor(status),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                            Row(
                              children: [
                                CustomIconWidget(
                                  iconName: 'location_on',
                                  color: AppTheme.neutralLight,
                                  size: 4.w,
                                ),
                                SizedBox(width: 1.w),
                                Expanded(
                                  child: Text(
                                    location,
                                    style: AppTheme
                                        .lightTheme.textTheme.bodySmall
                                        ?.copyWith(
                                      color: AppTheme.neutralLight,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 0.5.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'ID: $trackingNumber',
                                  style: AppTheme.lightTheme.textTheme.bodySmall
                                      ?.copyWith(
                                    color: AppTheme.neutralLight,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${submissionDate.day}/${submissionDate.month}/${submissionDate.year}',
                                  style: AppTheme.lightTheme.textTheme.bodySmall
                                      ?.copyWith(
                                    color: AppTheme.neutralLight,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showContextMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.neutralLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            if (onSetReminder != null)
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'alarm',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 6.w,
                ),
                title: Text('Set Reminder'),
                onTap: () {
                  Navigator.pop(context);
                  onSetReminder!();
                },
              ),
            if (onShareWithFriends != null)
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'group',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 6.w,
                ),
                title: Text('Share with Friends'),
                onTap: () {
                  Navigator.pop(context);
                  onShareWithFriends!();
                },
              ),
            if (onContactSupport != null)
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'support_agent',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 6.w,
                ),
                title: Text('Contact Support'),
                onTap: () {
                  Navigator.pop(context);
                  onContactSupport!();
                },
              ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }
}
