import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/complaint_card_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/filter_bottom_sheet_widget.dart';
import './widgets/success_metrics_widget.dart';

class MyReports extends StatefulWidget {
  const MyReports({Key? key}) : super(key: key);

  @override
  State<MyReports> createState() => _MyReportsState();
}

class _MyReportsState extends State<MyReports> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = false;
  bool _isSearching = false;
  String _searchQuery = '';

  Map<String, dynamic> _currentFilters = {
    'sortBy': 'Date (Newest First)',
    'status': 'All',
    'category': 'All',
    'dateRange': 'All Time',
  };

  // Mock data for complaints
  final List<Map<String, dynamic>> _allComplaints = [
    {
      "id": 1,
      "title": "Broken Street Light on MG Road",
      "status": "In Progress",
      "location": "MG Road, Sector 14, Gurgaon",
      "trackingNumber": "SW2024001",
      "imageUrl":
          "https://images.pexels.com/photos/1108572/pexels-photo-1108572.jpeg?auto=compress&cs=tinysrgb&w=400",
      "submissionDate": DateTime.now().subtract(Duration(days: 3)),
      "category": "Street Lights",
    },
    {
      "id": 2,
      "title": "Large Pothole Near Bus Stop",
      "status": "Resolved",
      "location": "Bus Stop, Phase 2, Gurgaon",
      "trackingNumber": "SW2024002",
      "imageUrl":
          "https://images.pexels.com/photos/1108101/pexels-photo-1108101.jpeg?auto=compress&cs=tinysrgb&w=400",
      "submissionDate": DateTime.now().subtract(Duration(days: 7)),
      "category": "Potholes",
    },
    {
      "id": 3,
      "title": "Overflowing Dustbin at Market",
      "status": "Submitted",
      "location": "Main Market, Sector 17, Gurgaon",
      "trackingNumber": "SW2024003",
      "imageUrl":
          "https://images.pexels.com/photos/2827392/pexels-photo-2827392.jpeg?auto=compress&cs=tinysrgb&w=400",
      "submissionDate": DateTime.now().subtract(Duration(days: 1)),
      "category": "Dustbins",
    },
    {
      "id": 4,
      "title": "Water Leakage on Main Street",
      "status": "In Progress",
      "location": "Main Street, Sector 12, Gurgaon",
      "trackingNumber": "SW2024004",
      "imageUrl":
          "https://images.pexels.com/photos/416978/pexels-photo-416978.jpeg?auto=compress&cs=tinysrgb&w=400",
      "submissionDate": DateTime.now().subtract(Duration(days: 5)),
      "category": "Water Supply",
    },
    {
      "id": 5,
      "title": "Blocked Drainage System",
      "status": "Resolved",
      "location": "Residential Area, Sector 8, Gurgaon",
      "trackingNumber": "SW2024005",
      "imageUrl":
          "https://images.pexels.com/photos/1108572/pexels-photo-1108572.jpeg?auto=compress&cs=tinysrgb&w=400",
      "submissionDate": DateTime.now().subtract(Duration(days: 10)),
      "category": "Drainage",
    },
    {
      "id": 6,
      "title": "Draft: Broken Footpath",
      "status": "Draft",
      "location": "Park Street, Sector 5, Gurgaon",
      "trackingNumber": "SW2024006",
      "imageUrl": "",
      "submissionDate": DateTime.now().subtract(Duration(hours: 2)),
      "category": "Others",
    },
  ];

  List<Map<String, dynamic>> _filteredComplaints = [];
  int _currentPage = 1;
  final int _itemsPerPage = 10;

  @override
  void initState() {
    super.initState();
    _filteredComplaints = List.from(_allComplaints);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreComplaints();
    }
  }

  Future<void> _loadMoreComplaints() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(seconds: 1));

    setState(() => _isLoading = false);
  }

  Future<void> _refreshComplaints() async {
    setState(() => _isLoading = true);

    // Simulate refresh
    await Future.delayed(Duration(seconds: 1));

    setState(() {
      _isLoading = false;
      _currentPage = 1;
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _filterComplaints();
    });
  }

  void _filterComplaints() {
    List<Map<String, dynamic>> filtered = List.from(_allComplaints);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((complaint) {
        final title = (complaint['title'] as String).toLowerCase();
        final location = (complaint['location'] as String).toLowerCase();
        final query = _searchQuery.toLowerCase();
        return title.contains(query) || location.contains(query);
      }).toList();
    }

    // Apply status filter
    if (_currentFilters['status'] != 'All') {
      filtered = filtered
          .where(
              (complaint) => complaint['status'] == _currentFilters['status'])
          .toList();
    }

    // Apply category filter
    if (_currentFilters['category'] != 'All') {
      filtered = filtered
          .where((complaint) =>
              complaint['category'] == _currentFilters['category'])
          .toList();
    }

    // Apply sorting
    switch (_currentFilters['sortBy']) {
      case 'Date (Newest First)':
        filtered.sort((a, b) => (b['submissionDate'] as DateTime)
            .compareTo(a['submissionDate'] as DateTime));
        break;
      case 'Date (Oldest First)':
        filtered.sort((a, b) => (a['submissionDate'] as DateTime)
            .compareTo(b['submissionDate'] as DateTime));
        break;
      case 'Status':
        filtered.sort(
            (a, b) => (a['status'] as String).compareTo(b['status'] as String));
        break;
    }

    setState(() {
      _filteredComplaints = filtered;
    });
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheetWidget(
        currentFilters: _currentFilters,
        onFiltersApplied: (filters) {
          setState(() {
            _currentFilters = filters;
            _filterComplaints();
          });
        },
      ),
    );
  }

  int get _totalReports =>
      _allComplaints.where((c) => c['status'] != 'Draft').length;
  int get _resolvedReports =>
      _allComplaints.where((c) => c['status'] == 'Resolved').length;
  double get _resolutionRate =>
      _totalReports > 0 ? (_resolvedReports / _totalReports) * 100 : 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'My Reports',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.primaryColor,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _showFilterBottomSheet,
            icon: CustomIconWidget(
              iconName: 'filter_list',
              color: Colors.white,
              size: 6.w,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            color: AppTheme.lightTheme.primaryColor,
            padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 2.h),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Search reports...',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'search',
                      color: AppTheme.neutralLight,
                      size: 5.w,
                    ),
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchController.clear();
                            _onSearchChanged('');
                          },
                          icon: CustomIconWidget(
                            iconName: 'clear',
                            color: AppTheme.neutralLight,
                            size: 5.w,
                          ),
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 1.5.h,
                  ),
                ),
              ),
            ),
          ),

          // Content
          Expanded(
            child: _filteredComplaints.isEmpty
                ? EmptyStateWidget(
                    onReportIssue: () =>
                        Navigator.pushNamed(context, '/report-issue'),
                  )
                : RefreshIndicator(
                    onRefresh: _refreshComplaints,
                    color: AppTheme.lightTheme.primaryColor,
                    child: CustomScrollView(
                      controller: _scrollController,
                      slivers: [
                        // Success Metrics
                        if (_totalReports > 0)
                          SliverToBoxAdapter(
                            child: SuccessMetricsWidget(
                              totalReports: _totalReports,
                              resolvedReports: _resolvedReports,
                              resolutionRate: _resolutionRate,
                            ),
                          ),

                        // Complaints List
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              if (index >= _filteredComplaints.length) {
                                return _isLoading
                                    ? Container(
                                        padding: EdgeInsets.all(4.w),
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            color: AppTheme
                                                .lightTheme.primaryColor,
                                          ),
                                        ),
                                      )
                                    : SizedBox.shrink();
                              }

                              final complaint = _filteredComplaints[index];
                              return ComplaintCardWidget(
                                complaint: complaint,
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/complaint-detail',
                                  arguments: complaint,
                                ),
                                onShare: () => _shareComplaint(complaint),
                                onEdit: complaint['status'] == 'Submitted'
                                    ? () => _editComplaint(complaint)
                                    : null,
                                onRate: complaint['status'] == 'Resolved'
                                    ? () => _rateComplaint(complaint)
                                    : null,
                                onDelete: complaint['status'] == 'Draft'
                                    ? () => _deleteComplaint(complaint)
                                    : null,
                                onSetReminder: () => _setReminder(complaint),
                                onShareWithFriends: () =>
                                    _shareWithFriends(complaint),
                                onContactSupport: () =>
                                    _contactSupport(complaint),
                              );
                            },
                            childCount: _filteredComplaints.length +
                                (_isLoading ? 1 : 0),
                          ),
                        ),

                        // Bottom padding
                        SliverToBoxAdapter(
                          child: SizedBox(height: 10.h),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2, // My Reports tab active
        selectedItemColor: AppTheme.lightTheme.primaryColor,
        unselectedItemColor: AppTheme.neutralLight,
        backgroundColor: Colors.white,
        elevation: 8,
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'home',
              color: AppTheme.neutralLight,
              size: 6.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'home',
              color: AppTheme.lightTheme.primaryColor,
              size: 6.w,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'add_circle_outline',
              color: AppTheme.neutralLight,
              size: 6.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'add_circle',
              color: AppTheme.lightTheme.primaryColor,
              size: 6.w,
            ),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'assignment',
              color: AppTheme.lightTheme.primaryColor,
              size: 6.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'assignment',
              color: AppTheme.lightTheme.primaryColor,
              size: 6.w,
            ),
            label: 'My Reports',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'admin_panel_settings',
              color: AppTheme.neutralLight,
              size: 6.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'admin_panel_settings',
              color: AppTheme.lightTheme.primaryColor,
              size: 6.w,
            ),
            label: 'Admin',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/home-dashboard');
              break;
            case 1:
              Navigator.pushNamed(context, '/report-issue');
              break;
            case 2:
              // Already on My Reports
              break;
            case 3:
              Navigator.pushNamed(context, '/admin-dashboard');
              break;
          }
        },
      ),
    );
  }

  void _shareComplaint(Map<String, dynamic> complaint) {
    // Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing complaint ${complaint['trackingNumber']}'),
        backgroundColor: AppTheme.successLight,
      ),
    );
  }

  void _editComplaint(Map<String, dynamic> complaint) {
    Navigator.pushNamed(context, '/report-issue', arguments: complaint);
  }

  void _rateComplaint(Map<String, dynamic> complaint) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Rate Resolution'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('How satisfied are you with the resolution?'),
            SizedBox(height: 2.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Thank you for your feedback!'),
                        backgroundColor: AppTheme.successLight,
                      ),
                    );
                  },
                  icon: CustomIconWidget(
                    iconName: 'star',
                    color: AppTheme.warningLight,
                    size: 8.w,
                  ),
                );
              }),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _deleteComplaint(Map<String, dynamic> complaint) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Draft'),
        content: Text('Are you sure you want to delete this draft?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _allComplaints.removeWhere((c) => c['id'] == complaint['id']);
                _filterComplaints();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Draft deleted successfully'),
                  backgroundColor: AppTheme.successLight,
                ),
              );
            },
            child: Text('Delete', style: TextStyle(color: AppTheme.errorLight)),
          ),
        ],
      ),
    );
  }

  void _setReminder(Map<String, dynamic> complaint) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder set for ${complaint['trackingNumber']}'),
        backgroundColor: AppTheme.successLight,
      ),
    );
  }

  void _shareWithFriends(Map<String, dynamic> complaint) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing with friends...'),
        backgroundColor: AppTheme.successLight,
      ),
    );
  }

  void _contactSupport(Map<String, dynamic> complaint) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contacting support for ${complaint['trackingNumber']}'),
        backgroundColor: AppTheme.successLight,
      ),
    );
  }
}
