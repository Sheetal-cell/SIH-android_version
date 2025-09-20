import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/complaint_category_card.dart';
import './widgets/emergency_contact_card.dart';
import './widgets/quick_stats_card.dart';
import './widgets/recent_activity_card.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({Key? key}) : super(key: key);

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;
  String _currentLocation = "Detecting location...";
  int _notificationCount = 3;
  bool _isRefreshing = false;

  // Mock data for complaint categories
  final List<Map<String, dynamic>> _complaintCategories = [
    {
      "id": 1,
      "title": "Potholes",
      "icon": "construction",
      "color": AppTheme.errorLight,
    },
    {
      "id": 2,
      "title": "Street Lights",
      "icon": "lightbulb",
      "color": AppTheme.warningLight,
    },
    {
      "id": 3,
      "title": "Waste Management",
      "icon": "delete",
      "color": AppTheme.successLight,
    },
    {
      "id": 4,
      "title": "Water Supply",
      "icon": "water_drop",
      "color": AppTheme.lightTheme.colorScheme.secondary,
    },
    {
      "id": 5,
      "title": "Others",
      "icon": "more_horiz",
      "color": AppTheme.neutralLight,
    },
  ];

  // Mock data for recent community complaints
  final List<Map<String, dynamic>> _recentComplaints = [
    {
      "id": 1,
      "title": "Large Pothole on MG Road",
      "description":
          "Deep pothole causing traffic issues and vehicle damage near the main intersection.",
      "location": "MG Road, Sector 14",
      "status": "in_progress",
      "timeAgo": "2h ago",
      "image":
          "https://images.pexels.com/photos/1051838/pexels-photo-1051838.jpeg?auto=compress&cs=tinysrgb&w=400",
    },
    {
      "id": 2,
      "title": "Street Light Not Working",
      "description":
          "Street light has been non-functional for the past week, creating safety concerns.",
      "location": "Park Avenue, Block C",
      "status": "pending",
      "timeAgo": "4h ago",
      "image":
          "https://images.pexels.com/photos/1108572/pexels-photo-1108572.jpeg?auto=compress&cs=tinysrgb&w=400",
    },
    {
      "id": 3,
      "title": "Overflowing Dustbin",
      "description":
          "Community dustbin overflowing for 3 days, attracting stray animals and creating hygiene issues.",
      "location": "Green Park, Phase 2",
      "status": "resolved",
      "timeAgo": "1d ago",
      "image":
          "https://images.pexels.com/photos/3735218/pexels-photo-3735218.jpeg?auto=compress&cs=tinysrgb&w=400",
    },
    {
      "id": 4,
      "title": "Water Leakage",
      "description":
          "Continuous water leakage from main pipeline causing road damage and water wastage.",
      "location": "Civil Lines, Near Hospital",
      "status": "assigned",
      "timeAgo": "6h ago",
      "image":
          "https://images.pexels.com/photos/1108101/pexels-photo-1108101.jpeg?auto=compress&cs=tinysrgb&w=400",
    },
  ];

  // Mock user statistics
  final Map<String, dynamic> _userStats = {
    "totalReports": 12,
    "resolvedReports": 8,
    "badges": 3,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _simulateLocationDetection();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _simulateLocationDetection() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _currentLocation = "Sector 14, Gurgaon, HR";
        });
      }
    });
  }

  Future<void> _onRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate refresh delay
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        _isRefreshing = false;
      });
      Fluttertoast.showToast(
        msg: "Feed updated successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppTheme.successLight,
        textColor: Colors.white,
      );
    }
  }

  void _onTabChanged(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        // Already on Home Dashboard
        break;
      case 1:
        Navigator.pushNamed(context, '/my-reports');
        break;
      case 2:
        // Navigate to Rewards (not implemented)
        Fluttertoast.showToast(
          msg: "Rewards section coming soon!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        break;
      case 3:
        // Navigate to Profile (not implemented)
        Fluttertoast.showToast(
          msg: "Profile section coming soon!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        break;
    }
  }

  void _onNotificationTap() {
    setState(() {
      _notificationCount = 0;
    });
    Fluttertoast.showToast(
      msg: "All notifications marked as read",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onLocationTap() {
    Fluttertoast.showToast(
      msg: "Location selection coming soon!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onReportIssueTap() {
    Navigator.pushNamed(context, '/report-issue');
  }

  void _onCategoryTap(Map<String, dynamic> category) {
    Navigator.pushNamed(context, '/report-issue');
  }

  void _onComplaintTap(Map<String, dynamic> complaint) {
    Navigator.pushNamed(context, '/complaint-detail');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _onRefresh,
          color: AppTheme.lightTheme.colorScheme.primary,
          child: CustomScrollView(
            slivers: [
              // Header Section
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status bar with location permission indicator
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color:
                                  AppTheme.successLight.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomIconWidget(
                                  iconName: 'location_on',
                                  color: AppTheme.successLight,
                                  size: 3.w,
                                ),
                                SizedBox(width: 1.w),
                                Text(
                                  'Location Enabled',
                                  style: AppTheme
                                      .lightTheme.textTheme.labelSmall
                                      ?.copyWith(
                                    color: AppTheme.successLight,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),

                      // Header with greeting and notification
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Good Morning,',
                                  style: AppTheme
                                      .lightTheme.textTheme.bodyMedium
                                      ?.copyWith(
                                    color: AppTheme.lightTheme.colorScheme
                                        .onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  'Rajesh Kumar',
                                  style: AppTheme
                                      .lightTheme.textTheme.headlineSmall
                                      ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Stack(
                            children: [
                              IconButton(
                                onPressed: _onNotificationTap,
                                icon: CustomIconWidget(
                                  iconName: 'notifications',
                                  color:
                                      AppTheme.lightTheme.colorScheme.onSurface,
                                  size: 6.w,
                                ),
                              ),
                              _notificationCount > 0
                                  ? Positioned(
                                      right: 8,
                                      top: 8,
                                      child: Container(
                                        padding: EdgeInsets.all(1.w),
                                        decoration: BoxDecoration(
                                          color: AppTheme.errorLight,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        constraints: BoxConstraints(
                                          minWidth: 4.w,
                                          minHeight: 2.h,
                                        ),
                                        child: Text(
                                          _notificationCount.toString(),
                                          style: AppTheme
                                              .lightTheme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 8.sp,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),

                      // Current location chip
                      GestureDetector(
                        onTap: _onLocationTap,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 3.w, vertical: 1.h),
                          decoration: BoxDecoration(
                            color: AppTheme.lightTheme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppTheme.lightTheme.colorScheme.outline,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomIconWidget(
                                iconName: 'location_on',
                                color: AppTheme.lightTheme.colorScheme.primary,
                                size: 4.w,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                _currentLocation,
                                style: AppTheme.lightTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 2.w),
                              CustomIconWidget(
                                iconName: 'keyboard_arrow_down',
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                                size: 4.w,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Hero Section - Report Issue Button
              SliverToBoxAdapter(
                child: Container(
                  margin: EdgeInsets.all(4.w),
                  child: ElevatedButton(
                    onPressed: _onReportIssueTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'camera_alt',
                          color: Colors.white,
                          size: 6.w,
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          'Report an Issue',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Complaint Categories Section
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Issue Categories',
                        style:
                            AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      SizedBox(
                        height: 12.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _complaintCategories.length,
                          itemBuilder: (context, index) {
                            final category = _complaintCategories[index];
                            return ComplaintCategoryCard(
                              title: category['title'] as String,
                              iconName: category['icon'] as String,
                              backgroundColor: category['color'] as Color,
                              onTap: () => _onCategoryTap(category),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Quick Stats Section
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  child: QuickStatsCard(userStats: _userStats),
                ),
              ),

              // Recent Activity Section
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Community Reports',
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (_isRefreshing)
                            SizedBox(
                              width: 4.w,
                              height: 2.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppTheme.lightTheme.colorScheme.primary,
                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
              ),

              // Recent Complaints List
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final complaint = _recentComplaints[index];
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: RecentActivityCard(
                        complaint: complaint,
                        onTap: () => _onComplaintTap(complaint),
                      ),
                    );
                  },
                  childCount: _recentComplaints.length,
                ),
              ),

              // Emergency Contact Section
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  child: const EmergencyContactCard(),
                ),
              ),

              // Bottom padding for tab bar
              SliverToBoxAdapter(
                child: SizedBox(height: 10.h),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabChanged,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        selectedItemColor: AppTheme.lightTheme.colorScheme.primary,
        unselectedItemColor: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'home',
              color: _currentIndex == 0
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 6.w,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'assignment',
              color: _currentIndex == 1
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 6.w,
            ),
            label: 'My Reports',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'military_tech',
              color: _currentIndex == 2
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 6.w,
            ),
            label: 'Rewards',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'person',
              color: _currentIndex == 3
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 6.w,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
