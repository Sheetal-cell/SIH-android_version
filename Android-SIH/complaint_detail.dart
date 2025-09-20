import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/admin_updates_widget.dart';
import './widgets/audio_player_widget.dart';
import './widgets/complaint_image_gallery.dart';
import './widgets/location_map_widget.dart';
import './widgets/rating_feedback_widget.dart';
import './widgets/status_timeline_widget.dart';

class ComplaintDetail extends StatefulWidget {
  const ComplaintDetail({Key? key}) : super(key: key);

  @override
  State<ComplaintDetail> createState() => _ComplaintDetailState();
}

class _ComplaintDetailState extends State<ComplaintDetail> {
  bool _isDescriptionExpanded = false;

  // Mock complaint data
  final Map<String, dynamic> complaintData = {
    "id": "CMP-2025-001234",
    "title": "Large Pothole on MG Road Near City Mall",
    "category": "Road Infrastructure",
    "priority": "high",
    "status": "in_progress",
    "submissionDate": "15 Sep 2025, 10:30 AM",
    "description":
        """There is a very large and dangerous pothole on MG Road, approximately 50 meters before the City Mall entrance. The pothole is about 2 feet wide and 8 inches deep, causing significant inconvenience to vehicles and pedestrians. During monsoon, it fills with water making it even more hazardous. Several vehicles have already suffered tire damage. This needs immediate attention as it's on a major road with heavy traffic throughout the day. The pothole has been growing larger over the past month and poses a serious safety risk to commuters.""",
    "images": [
      "https://images.pexels.com/photos/163016/highway-the-way-forward-road-marking-163016.jpeg",
      "https://images.pexels.com/photos/1051838/pexels-photo-1051838.jpeg",
      "https://images.pexels.com/photos/2199293/pexels-photo-2199293.jpeg"
    ],
    "audioUrl": "https://www.soundjay.com/misc/sounds/bell-ringing-05.wav",
    "location": {
      "latitude": 28.6139,
      "longitude": 77.2090,
      "address":
          "MG Road, Near City Mall, Connaught Place, New Delhi, Delhi 110001"
    },
    "submittedBy": {
      "name": "Rajesh Kumar",
      "phone": "+91 98765 43210",
      "email": "rajesh.kumar@email.com"
    }
  };

  final List<Map<String, dynamic>> statusHistory = [
    {
      "status": "submitted",
      "timestamp": "15 Sep 2025, 10:30 AM",
      "description": "Complaint submitted by citizen",
      "estimatedCompletion": null
    },
    {
      "status": "acknowledged",
      "timestamp": "15 Sep 2025, 2:15 PM",
      "description": "Complaint acknowledged by Municipal Corporation",
      "estimatedCompletion": null
    },
    {
      "status": "assigned",
      "timestamp": "16 Sep 2025, 9:00 AM",
      "description": "Assigned to Road Maintenance Team - Zone 3",
      "estimatedCompletion": "20 Sep 2025"
    },
    {
      "status": "in_progress",
      "timestamp": "17 Sep 2025, 11:30 AM",
      "description": "Work started - Materials procured and team deployed",
      "estimatedCompletion": "19 Sep 2025"
    }
  ];

  final List<Map<String, dynamic>> adminUpdates = [
    {
      "adminName": "Suresh Sharma",
      "role": "Road Inspector",
      "timestamp": "16 Sep 2025, 3:45 PM",
      "message":
          "Site inspection completed. Confirmed the severity of the pothole. Work order has been issued to the maintenance team. Expected to start work by tomorrow morning.",
      "progressImages": []
    },
    {
      "adminName": "Amit Verma",
      "role": "Team Supervisor",
      "timestamp": "17 Sep 2025, 12:00 PM",
      "message":
          "Work has commenced. We have cordoned off the area and started the repair process. The pothole is being filled with proper road mix material. Work should be completed by tomorrow evening.",
      "progressImages": [
        "https://images.pexels.com/photos/1051838/pexels-photo-1051838.jpeg",
        "https://images.pexels.com/photos/2199293/pexels-photo-2199293.jpeg"
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildComplaintHeader(),
                  SizedBox(height: 3.h),
                  ComplaintImageGallery(
                    images: (complaintData['images'] as List).cast<String>(),
                    heroTag: 'complaint-${complaintData['id']}',
                  ),
                  SizedBox(height: 3.h),
                  AudioPlayerWidget(
                    audioUrl: complaintData['audioUrl'] as String?,
                  ),
                  SizedBox(height: 3.h),
                  _buildDescriptionSection(),
                  SizedBox(height: 3.h),
                  StatusTimelineWidget(
                    statusHistory: statusHistory,
                    currentStatus: complaintData['status'] as String,
                  ),
                  SizedBox(height: 3.h),
                  LocationMapWidget(
                    latitude: (complaintData['location'] as Map)['latitude']
                        as double,
                    longitude: (complaintData['location'] as Map)['longitude']
                        as double,
                    address:
                        (complaintData['location'] as Map)['address'] as String,
                  ),
                  SizedBox(height: 3.h),
                  AdminUpdatesWidget(
                    adminUpdates: adminUpdates,
                  ),
                  SizedBox(height: 3.h),
                  RatingFeedbackWidget(
                    isResolved: complaintData['status'] == 'resolved' ||
                        complaintData['status'] == 'closed',
                    onSubmitFeedback: _handleFeedbackSubmission,
                  ),
                  SizedBox(height: 10.h), // Space for bottom actions
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomActions(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 0,
      floating: true,
      pinned: true,
      backgroundColor: AppTheme.lightTheme.primaryColor,
      leading: IconButton(
        icon: CustomIconWidget(
          iconName: 'arrow_back',
          color: AppTheme.lightTheme.colorScheme.onPrimary,
          size: 24,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        'Complaint Details',
        style: AppTheme.lightTheme.appBarTheme.titleTextStyle,
      ),
      actions: [
        IconButton(
          icon: CustomIconWidget(
            iconName: 'share',
            color: AppTheme.lightTheme.colorScheme.onPrimary,
            size: 24,
          ),
          onPressed: _shareComplaint,
        ),
        IconButton(
          icon: CustomIconWidget(
            iconName: 'more_vert',
            color: AppTheme.lightTheme.colorScheme.onPrimary,
            size: 24,
          ),
          onPressed: _showMoreOptions,
        ),
      ],
    );
  }

  Widget _buildComplaintHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'ID: ${complaintData['id']}',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: _getPriorityColor(complaintData['priority'] as String)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _getPriorityColor(complaintData['priority'] as String),
                  width: 1,
                ),
              ),
              child: Text(
                (complaintData['priority'] as String).toUpperCase(),
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: _getPriorityColor(complaintData['priority'] as String),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        Text(
          complaintData['title'] as String,
          style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 1.h),
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                complaintData['category'] as String,
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(width: 3.w),
            CustomIconWidget(
              iconName: 'schedule',
              size: 16,
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
            SizedBox(width: 1.w),
            Text(
              complaintData['submissionDate'] as String,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
          decoration: BoxDecoration(
            color: _getStatusColor(complaintData['status'] as String)
                .withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _getStatusColor(complaintData['status'] as String),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 2.w,
                height: 2.w,
                decoration: BoxDecoration(
                  color: _getStatusColor(complaintData['status'] as String),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2.w),
              Text(
                _getStatusDisplayName(complaintData['status'] as String),
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: _getStatusColor(complaintData['status'] as String),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection() {
    final description = complaintData['description'] as String;
    final isLongDescription = description.length > 200;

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
                iconName: 'description',
                size: 20,
                color: AppTheme.lightTheme.primaryColor,
              ),
              SizedBox(width: 2.w),
              Text(
                'Description',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.primaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            isLongDescription && !_isDescriptionExpanded
                ? '${description.substring(0, 200)}...'
                : description,
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
          if (isLongDescription) ...[
            SizedBox(height: 1.h),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isDescriptionExpanded = !_isDescriptionExpanded;
                });
              },
              child: Text(
                _isDescriptionExpanded ? 'Show Less' : 'Read More',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.lightTheme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _shareComplaint,
                icon: CustomIconWidget(
                  iconName: 'share',
                  size: 18,
                  color: AppTheme.lightTheme.primaryColor,
                ),
                label: Text('Share'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                ),
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _addUpdate,
                icon: CustomIconWidget(
                  iconName: 'add_a_photo',
                  size: 18,
                  color: AppTheme.lightTheme.primaryColor,
                ),
                label: Text('Add Update'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                ),
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _contactSupport,
                icon: CustomIconWidget(
                  iconName: 'support_agent',
                  size: 18,
                  color: AppTheme.lightTheme.colorScheme.onPrimary,
                ),
                label: Text('Support'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return AppTheme.errorLight;
      case 'medium':
        return AppTheme.warningLight;
      case 'low':
        return AppTheme.successLight;
      default:
        return AppTheme.lightTheme.colorScheme.onSurfaceVariant;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return AppTheme.lightTheme.colorScheme.secondary;
      case 'acknowledged':
      case 'assigned':
      case 'in_progress':
        return AppTheme.warningLight;
      case 'resolved':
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
        return 'Submitted';
      case 'acknowledged':
        return 'Acknowledged';
      case 'assigned':
        return 'Assigned';
      case 'in_progress':
        return 'In Progress';
      case 'resolved':
        return 'Resolved';
      case 'closed':
        return 'Closed';
      case 'rejected':
        return 'Rejected';
      default:
        return status;
    }
  }

  void _shareComplaint() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing complaint ${complaintData['id']}...'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CustomIconWidget(
                iconName: 'bookmark',
                size: 24,
                color: AppTheme.lightTheme.colorScheme.onSurface,
              ),
              title: Text('Save Complaint'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Complaint saved')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'report',
                size: 24,
                color: AppTheme.errorLight,
              ),
              title: Text('Report Issue'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Issue reported')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _addUpdate() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add update feature coming soon')),
    );
  }

  void _contactSupport() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Connecting to support...')),
    );
  }

  void _handleFeedbackSubmission(int rating, String feedback) {
    // Handle feedback submission
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Feedback submitted: $rating stars')),
    );
  }
}
