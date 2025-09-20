import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/complaint_item_widget.dart';
import './widgets/filter_chip_widget.dart';
import './widgets/map_preview_widget.dart';
import './widgets/metrics_card_widget.dart';
import './widgets/quick_action_button_widget.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({Key? key}) : super(key: key);

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedFilterIndex = 0;
  bool _isRefreshing = false;

  final List<String> _filterOptions = [
    'All',
    'Urgent',
    'High',
    'Medium',
    'Low',
    'Assigned',
    'Unassigned'
  ];

  final List<Map<String, dynamic>> _metricsData = [
    {
      'title': 'Active Complaints',
      'value': '247',
      'trend': '+12% this week',
      'isPositive': false,
      'color': AppTheme.lightTheme.colorScheme.surface,
    },
    {
      'title': 'New Today',
      'value': '18',
      'trend': '+5 from yesterday',
      'isPositive': true,
      'color': AppTheme.lightTheme.colorScheme.surface,
    },
    {
      'title': 'Resolution Rate',
      'value': '78%',
      'trend': '+3% this month',
      'isPositive': true,
      'color': AppTheme.lightTheme.colorScheme.surface,
    },
    {
      'title': 'Avg Response',
      'value': '2.4h',
      'trend': '-0.3h improved',
      'isPositive': true,
      'color': AppTheme.lightTheme.colorScheme.surface,
    },
  ];

  final List<Map<String, dynamic>> _recentComplaints = [
    {
      'id': 'SW2024001',
      'title': 'Pothole on MG Road causing traffic issues',
      'location': 'MG Road, Sector 14, Gurgaon',
      'status': 'pending',
      'priority': 'urgent',
      'assignedTo': 'Rajesh Kumar',
      'imageUrl':
          'https://images.pexels.com/photos/163016/highway-the-way-forward-road-marking-163016.jpeg',
      'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
    },
    {
      'id': 'SW2024002',
      'title': 'Street light not working near bus stop',
      'location': 'Bus Stop, Cyber City, Gurgaon',
      'status': 'assigned',
      'priority': 'high',
      'assignedTo': 'Amit Singh',
      'imageUrl':
          'https://images.pexels.com/photos/301920/pexels-photo-301920.jpeg',
      'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
    },
    {
      'id': 'SW2024003',
      'title': 'Overflowing dustbin attracting stray animals',
      'location': 'Park Avenue, DLF Phase 2',
      'status': 'in_progress',
      'priority': 'medium',
      'assignedTo': 'Priya Sharma',
      'imageUrl':
          'https://images.pexels.com/photos/2827392/pexels-photo-2827392.jpeg',
      'timestamp': DateTime.now().subtract(const Duration(hours: 6)),
    },
    {
      'id': 'SW2024004',
      'title': 'Broken footpath near school entrance',
      'location': 'Delhi Public School, Sector 45',
      'status': 'pending',
      'priority': 'high',
      'assignedTo': 'Unassigned',
      'imageUrl':
          'https://images.pexels.com/photos/1029604/pexels-photo-1029604.jpeg',
      'timestamp': DateTime.now().subtract(const Duration(hours: 8)),
    },
    {
      'id': 'SW2024005',
      'title': 'Water logging issue during monsoon',
      'location': 'Golf Course Road, Sector 56',
      'status': 'resolved',
      'priority': 'low',
      'assignedTo': 'Vikash Yadav',
      'imageUrl':
          'https://images.pexels.com/photos/1029604/pexels-photo-1029604.jpeg',
      'timestamp': DateTime.now().subtract(const Duration(days: 1)),
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });
  }

  void _navigateToComplaintDetail(Map<String, dynamic> complaint) {
    Navigator.pushNamed(context, '/complaint-detail', arguments: complaint);
  }

  void _navigateToMapView() {
    Navigator.pushNamed(context, '/admin-map-view');
  }

  void _showQuickActionDialog(String action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            action,
            style: AppTheme.lightTheme.textTheme.titleMedium,
          ),
          content: Text(
            'This feature will be available in the next update.',
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'OK',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  List<Map<String, dynamic>> _getFilteredComplaints() {
    if (_selectedFilterIndex == 0) return _recentComplaints;

    String selectedFilter = _filterOptions[_selectedFilterIndex].toLowerCase();

    return _recentComplaints.where((complaint) {
      if (selectedFilter == 'assigned') {
        return (complaint['assignedTo'] as String) != 'Unassigned';
      } else if (selectedFilter == 'unassigned') {
        return (complaint['assignedTo'] as String) == 'Unassigned';
      } else {
        return (complaint['priority'] as String).toLowerCase() ==
            selectedFilter;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.lightTheme.colorScheme.shadow
                        .withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 12.w,
                    height: 12.w,
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CustomIconWidget(
                      iconName: 'account_balance',
                      color: AppTheme.lightTheme.colorScheme.onPrimary,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Admin Dashboard',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Gurgaon Municipal Corporation',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Stack(
                    children: [
                      CustomIconWidget(
                        iconName: 'notifications',
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                        size: 24,
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: AppTheme.errorLight,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Tab Bar
            Container(
              color: AppTheme.lightTheme.colorScheme.surface,
              child: TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Dashboard'),
                  Tab(text: 'Map'),
                  Tab(text: 'Analytics'),
                  Tab(text: 'Settings'),
                ],
              ),
            ),

            // Tab Bar View
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Dashboard Tab
                  RefreshIndicator(
                    onRefresh: _handleRefresh,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(4.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Metrics Cards
                          Wrap(
                            spacing: 3.w,
                            runSpacing: 2.h,
                            children: _metricsData.map((metric) {
                              return MetricsCardWidget(
                                title: metric['title'],
                                value: metric['value'],
                                trend: metric['trend'],
                                isPositiveTrend: metric['isPositive'],
                                cardColor: metric['color'],
                              );
                            }).toList(),
                          ),

                          SizedBox(height: 3.h),

                          // Map Preview
                          MapPreviewWidget(
                            onTap: _navigateToMapView,
                          ),

                          // Quick Actions
                          Text(
                            'Quick Actions',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              QuickActionButtonWidget(
                                title: 'Assign Team',
                                iconName: 'group',
                                backgroundColor:
                                    AppTheme.lightTheme.colorScheme.primary,
                                onTap: () =>
                                    _showQuickActionDialog('Assign Team'),
                              ),
                              QuickActionButtonWidget(
                                title: 'Update Status',
                                iconName: 'update',
                                backgroundColor: AppTheme.secondaryLight,
                                onTap: () =>
                                    _showQuickActionDialog('Update Status'),
                              ),
                              QuickActionButtonWidget(
                                title: 'Generate Report',
                                iconName: 'assessment',
                                backgroundColor: AppTheme.warningLight,
                                onTap: () =>
                                    _showQuickActionDialog('Generate Report'),
                              ),
                            ],
                          ),

                          SizedBox(height: 3.h),

                          // Filter Chips
                          Text(
                            'Recent Complaints',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          SizedBox(
                            height: 5.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _filterOptions.length,
                              itemBuilder: (context, index) {
                                return FilterChipWidget(
                                  label: _filterOptions[index],
                                  isSelected: _selectedFilterIndex == index,
                                  onTap: () {
                                    setState(() {
                                      _selectedFilterIndex = index;
                                    });
                                  },
                                );
                              },
                            ),
                          ),

                          SizedBox(height: 2.h),

                          // Complaints List
                          _isRefreshing
                              ? Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(4.h),
                                    child: CircularProgressIndicator(
                                      color: AppTheme
                                          .lightTheme.colorScheme.primary,
                                    ),
                                  ),
                                )
                              : _getFilteredComplaints().isEmpty
                                  ? Center(
                                      child: Padding(
                                        padding: EdgeInsets.all(4.h),
                                        child: Column(
                                          children: [
                                            CustomIconWidget(
                                              iconName: 'inbox',
                                              color: AppTheme.lightTheme
                                                  .colorScheme.outline,
                                              size: 48,
                                            ),
                                            SizedBox(height: 2.h),
                                            Text(
                                              'No complaints found',
                                              style: AppTheme.lightTheme
                                                  .textTheme.titleSmall
                                                  ?.copyWith(
                                                color: AppTheme.lightTheme
                                                    .colorScheme.onSurface
                                                    .withValues(alpha: 0.7),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount:
                                          _getFilteredComplaints().length,
                                      itemBuilder: (context, index) {
                                        final complaint =
                                            _getFilteredComplaints()[index];
                                        return ComplaintItemWidget(
                                          complaint: complaint,
                                          onTap: () =>
                                              _navigateToComplaintDetail(
                                                  complaint),
                                        );
                                      },
                                    ),
                        ],
                      ),
                    ),
                  ),

                  // Map Tab
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'map',
                          color: AppTheme.lightTheme.colorScheme.primary,
                          size: 64,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'Interactive Map View',
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          'Full map functionality will be available soon',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 3.h),
                        ElevatedButton(
                          onPressed: _navigateToMapView,
                          child: Text('Open Map View'),
                        ),
                      ],
                    ),
                  ),

                  // Analytics Tab
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'analytics',
                          color: AppTheme.lightTheme.colorScheme.primary,
                          size: 64,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'Analytics Dashboard',
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          'Detailed analytics and reports coming soon',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  // Settings Tab
                  SingleChildScrollView(
                    padding: EdgeInsets.all(4.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Settings',
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        _buildSettingsItem(
                          'Profile Settings',
                          'manage_accounts',
                          () => _showQuickActionDialog('Profile Settings'),
                        ),
                        _buildSettingsItem(
                          'Notification Preferences',
                          'notifications',
                          () => _showQuickActionDialog(
                              'Notification Preferences'),
                        ),
                        _buildSettingsItem(
                          'Team Management',
                          'group',
                          () => _showQuickActionDialog('Team Management'),
                        ),
                        _buildSettingsItem(
                          'Export Data',
                          'download',
                          () => _showQuickActionDialog('Export Data'),
                        ),
                        _buildSettingsItem(
                          'Help & Support',
                          'help',
                          () => _showQuickActionDialog('Help & Support'),
                        ),
                        _buildSettingsItem(
                          'Logout',
                          'logout',
                          () => Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/home-dashboard',
                            (route) => false,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(String title, String iconName, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
        margin: EdgeInsets.only(bottom: 1.h),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: AppTheme.lightTheme.colorScheme.onSurface,
              size: 24,
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                title,
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
            ),
            CustomIconWidget(
              iconName: 'chevron_right',
              color: AppTheme.lightTheme.colorScheme.outline,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
