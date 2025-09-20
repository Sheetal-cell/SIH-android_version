import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/complaint_bottom_sheet.dart';
import './widgets/map_filter_panel.dart';
import './widgets/map_search_bar.dart';

class AdminMapView extends StatefulWidget {
  const AdminMapView({Key? key}) : super(key: key);

  @override
  State<AdminMapView> createState() => _AdminMapViewState();
}

class _AdminMapViewState extends State<AdminMapView> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  Map<String, dynamic>? _selectedComplaint;
  bool _showFilterPanel = false;
  bool _showHeatMap = false;
  MapType _currentMapType = MapType.normal;
  LatLng _currentLocation = const LatLng(12.9716, 77.5946); // Bangalore center

  final List<Map<String, dynamic>> _complaints = [
    {
      "id": 1,
      "title": "Large pothole on MG Road causing traffic issues",
      "description":
          "Deep pothole near the metro station entrance blocking vehicle movement",
      "category": "Pothole",
      "severity": "High",
      "status": "Pending",
      "location": "MG Road, Near Metro Station",
      "latitude": 12.9758,
      "longitude": 77.6081,
      "image":
          "https://images.pexels.com/photos/1004409/pexels-photo-1004409.jpeg?auto=compress&cs=tinysrgb&w=800",
      "reportedBy": "Rajesh Kumar",
      "reportedDate": "15/09/2025",
      "estimatedCost": "₹15,000",
      "estimatedTime": "2-3 days",
      "assignedTeam": null,
    },
    {
      "id": 2,
      "title": "Broken streetlight creating safety concerns",
      "description":
          "Non-functional streetlight in residential area causing visibility issues at night",
      "category": "Streetlight",
      "severity": "Medium",
      "status": "In Progress",
      "location": "Brigade Road, Sector 4",
      "latitude": 12.9716,
      "longitude": 77.6040,
      "image":
          "https://images.pexels.com/photos/1108572/pexels-photo-1108572.jpeg?auto=compress&cs=tinysrgb&w=800",
      "reportedBy": "Priya Sharma",
      "reportedDate": "14/09/2025",
      "estimatedCost": "₹3,500",
      "estimatedTime": "1 day",
      "assignedTeam": "Electrical Team A",
    },
    {
      "id": 3,
      "title": "Overflowing dustbin attracting pests",
      "description":
          "Municipal dustbin overflowing for past week, creating unhygienic conditions",
      "category": "Dustbin",
      "severity": "High",
      "status": "Assigned",
      "location": "Commercial Street, Market Area",
      "latitude": 12.9833,
      "longitude": 77.6167,
      "image":
          "https://images.pexels.com/photos/3735218/pexels-photo-3735218.jpeg?auto=compress&cs=tinysrgb&w=800",
      "reportedBy": "Mohammed Ali",
      "reportedDate": "13/09/2025",
      "estimatedCost": "₹500",
      "estimatedTime": "4 hours",
      "assignedTeam": "Sanitation Team B",
    },
    {
      "id": 4,
      "title": "Water leakage from main pipeline",
      "description":
          "Continuous water leakage causing road damage and water wastage",
      "category": "Water",
      "severity": "High",
      "status": "Pending",
      "location": "Koramangala 5th Block",
      "latitude": 12.9352,
      "longitude": 77.6245,
      "image":
          "https://images.pexels.com/photos/416978/pexels-photo-416978.jpeg?auto=compress&cs=tinysrgb&w=800",
      "reportedBy": "Anita Reddy",
      "reportedDate": "16/09/2025",
      "estimatedCost": "₹25,000",
      "estimatedTime": "3-5 days",
      "assignedTeam": null,
    },
    {
      "id": 5,
      "title": "Blocked drainage causing waterlogging",
      "description":
          "Storm drain blocked with debris causing flooding during rain",
      "category": "Drainage",
      "severity": "Medium",
      "status": "Resolved",
      "location": "Indiranagar 100 Feet Road",
      "latitude": 12.9719,
      "longitude": 77.6412,
      "image":
          "https://images.pexels.com/photos/1108572/pexels-photo-1108572.jpeg?auto=compress&cs=tinysrgb&w=800",
      "reportedBy": "Suresh Babu",
      "reportedDate": "10/09/2025",
      "estimatedCost": "₹8,000",
      "estimatedTime": "1 day",
      "assignedTeam": "Infrastructure Team C",
    },
    {
      "id": 6,
      "title": "Multiple potholes on service road",
      "description":
          "Series of potholes making road dangerous for two-wheelers",
      "category": "Pothole",
      "severity": "Medium",
      "status": "In Progress",
      "location": "Whitefield Main Road",
      "latitude": 12.9698,
      "longitude": 77.7500,
      "image":
          "https://images.pexels.com/photos/1004409/pexels-photo-1004409.jpeg?auto=compress&cs=tinysrgb&w=800",
      "reportedBy": "Kavitha Nair",
      "reportedDate": "12/09/2025",
      "estimatedCost": "₹20,000",
      "estimatedTime": "4-5 days",
      "assignedTeam": "Road Maintenance Team",
    },
  ];

  List<Map<String, dynamic>> _filteredComplaints = [];
  Map<String, dynamic> _currentFilters = {};

  @override
  void initState() {
    super.initState();
    _filteredComplaints = List.from(_complaints);
    _getCurrentLocation();
    _createMarkers();
  }

  Future<void> _getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition();
        setState(() {
          _currentLocation = LatLng(position.latitude, position.longitude);
        });

        if (_mapController != null) {
          _mapController!.animateCamera(
            CameraUpdate.newLatLng(_currentLocation),
          );
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting location: $e');
      }
    }
  }

  void _createMarkers() {
    final Set<Marker> markers = {};

    for (final complaint in _filteredComplaints) {
      final markerId = MarkerId(complaint['id'].toString());
      final marker = Marker(
        markerId: markerId,
        position: LatLng(
          complaint['latitude'] as double,
          complaint['longitude'] as double,
        ),
        onTap: () => _onMarkerTapped(complaint),
        icon: BitmapDescriptor.defaultMarkerWithHue(
            _getMarkerColor(complaint['severity'] as String)),
      );
      markers.add(marker);
    }

    setState(() {
      _markers = markers;
    });
  }

  double _getMarkerColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
      case 'urgent':
        return BitmapDescriptor.hueRed;
      case 'medium':
      case 'moderate':
        return BitmapDescriptor.hueOrange;
      case 'low':
        return BitmapDescriptor.hueGreen;
      default:
        return BitmapDescriptor.hueBlue;
    }
  }

  void _onMarkerTapped(Map<String, dynamic> complaint) {
    setState(() {
      _selectedComplaint = complaint;
    });
    _showComplaintBottomSheet(complaint);
  }

  void _showComplaintBottomSheet(Map<String, dynamic> complaint) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ComplaintBottomSheet(
        complaint: complaint,
        onAssign: () {
          Navigator.pop(context);
          _showAssignDialog(complaint);
        },
        onUpdateStatus: () {
          Navigator.pop(context);
          _showStatusUpdateDialog(complaint);
        },
        onAddNote: () {
          Navigator.pop(context);
          _showAddNoteDialog(complaint);
        },
        onViewDetails: () {
          Navigator.pop(context);
          Navigator.pushNamed(context, '/complaint-detail',
              arguments: complaint);
        },
      ),
    );
  }

  void _showAssignDialog(Map<String, dynamic> complaint) {
    final teams = [
      'Electrical Team A',
      'Road Maintenance Team',
      'Sanitation Team B',
      'Infrastructure Team C'
    ];
    String? selectedTeam;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Assign Team'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Select a team to assign this complaint:'),
            SizedBox(height: 2.h),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'Select Team',
                border: OutlineInputBorder(),
              ),
              items: teams
                  .map((team) => DropdownMenuItem(
                        value: team,
                        child: Text(team),
                      ))
                  .toList(),
              onChanged: (value) => selectedTeam = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedTeam != null) {
                setState(() {
                  final index =
                      _complaints.indexWhere((c) => c['id'] == complaint['id']);
                  if (index != -1) {
                    _complaints[index]['assignedTeam'] = selectedTeam;
                    _complaints[index]['status'] = 'Assigned';
                  }
                });
                _applyFilters(_currentFilters);
                Navigator.pop(context);
              }
            },
            child: Text('Assign'),
          ),
        ],
      ),
    );
  }

  void _showStatusUpdateDialog(Map<String, dynamic> complaint) {
    final statuses = ['Pending', 'In Progress', 'Assigned', 'Resolved'];
    String? selectedStatus = complaint['status'] as String;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Update Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Update complaint status:'),
            SizedBox(height: 2.h),
            DropdownButtonFormField<String>(
              value: selectedStatus,
              decoration: InputDecoration(
                labelText: 'Status',
                border: OutlineInputBorder(),
              ),
              items: statuses
                  .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                  .toList(),
              onChanged: (value) => selectedStatus = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedStatus != null) {
                setState(() {
                  final index =
                      _complaints.indexWhere((c) => c['id'] == complaint['id']);
                  if (index != -1) {
                    _complaints[index]['status'] = selectedStatus;
                  }
                });
                _applyFilters(_currentFilters);
                Navigator.pop(context);
              }
            },
            child: Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showAddNoteDialog(Map<String, dynamic> complaint) {
    final noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Add a note for this complaint:'),
            SizedBox(height: 2.h),
            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Note',
                border: OutlineInputBorder(),
                hintText: 'Enter your note here...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (noteController.text.isNotEmpty) {
                // Add note logic here
                Navigator.pop(context);
              }
            },
            child: Text('Add Note'),
          ),
        ],
      ),
    );
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  void _onSearch(String query) {
    // Implement search functionality
    if (query.isNotEmpty) {
      final searchResults = _complaints
          .where((complaint) =>
              (complaint['title'] as String)
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              (complaint['location'] as String)
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              (complaint['category'] as String)
                  .toLowerCase()
                  .contains(query.toLowerCase()))
          .toList();

      setState(() {
        _filteredComplaints = searchResults;
      });
      _createMarkers();
    } else {
      _applyFilters(_currentFilters);
    }
  }

  void _applyFilters(Map<String, dynamic> filters) {
    _currentFilters = filters;
    List<Map<String, dynamic>> filtered = List.from(_complaints);

    if (filters['category'] != null && filters['category'] != 'All') {
      filtered = filtered
          .where((complaint) =>
              (complaint['category'] as String).toLowerCase() ==
              (filters['category'] as String).toLowerCase())
          .toList();
    }

    if (filters['status'] != null && filters['status'] != 'All') {
      filtered = filtered
          .where((complaint) =>
              (complaint['status'] as String).toLowerCase() ==
              (filters['status'] as String).toLowerCase())
          .toList();
    }

    if (filters['priority'] != null && filters['priority'] != 'All') {
      filtered = filtered
          .where((complaint) =>
              (complaint['severity'] as String).toLowerCase() ==
              (filters['priority'] as String).toLowerCase())
          .toList();
    }

    if (filters['dateRange'] != null) {
      final DateTimeRange dateRange = filters['dateRange'] as DateTimeRange;
      filtered = filtered.where((complaint) {
        final parts = (complaint['reportedDate'] as String).split('/');
        final complaintDate = DateTime(
          int.parse(parts[2]),
          int.parse(parts[1]),
          int.parse(parts[0]),
        );
        return complaintDate
                .isAfter(dateRange.start.subtract(const Duration(days: 1))) &&
            complaintDate.isBefore(dateRange.end.add(const Duration(days: 1)));
      }).toList();
    }

    setState(() {
      _filteredComplaints = filtered;
    });
    _createMarkers();
  }

  void _toggleMapType() {
    setState(() {
      _currentMapType = _currentMapType == MapType.normal
          ? MapType.satellite
          : _currentMapType == MapType.satellite
              ? MapType.terrain
              : MapType.normal;
    });
  }

  void _addFieldReport() {
    Navigator.pushNamed(context, '/report-issue');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Map View'),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Padding(
            padding: EdgeInsets.all(3.w),
            child: CustomIconWidget(
              iconName: 'arrow_back',
              color: AppTheme.lightTheme.colorScheme.onPrimary,
              size: 6.w,
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: _toggleMapType,
            child: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'layers',
                color: AppTheme.lightTheme.colorScheme.onPrimary,
                size: 6.w,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _showHeatMap = !_showHeatMap),
            child: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: _showHeatMap ? 'visibility_off' : 'visibility',
                color: AppTheme.lightTheme.colorScheme.onPrimary,
                size: 6.w,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/admin-dashboard'),
            child: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'dashboard',
                color: AppTheme.lightTheme.colorScheme.onPrimary,
                size: 6.w,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _currentLocation,
              zoom: 12.0,
            ),
            markers: _markers,
            mapType: _currentMapType,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: MapSearchBar(
              onSearch: _onSearch,
              onFilterTap: () => setState(() => _showFilterPanel = true),
            ),
          ),
          if (_showFilterPanel)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.5),
                child: Center(
                  child: MapFilterPanel(
                    onFiltersChanged: _applyFilters,
                    onClose: () => setState(() => _showFilterPanel = false),
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: 10.h,
            right: 4.w,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: "location",
                  onPressed: _getCurrentLocation,
                  backgroundColor: AppTheme.lightTheme.colorScheme.surface,
                  child: CustomIconWidget(
                    iconName: 'my_location',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 6.w,
                  ),
                ),
                SizedBox(height: 2.h),
                FloatingActionButton(
                  heroTag: "add_report",
                  onPressed: _addFieldReport,
                  child: CustomIconWidget(
                    iconName: 'add',
                    color: AppTheme.lightTheme.colorScheme.onSecondary,
                    size: 6.w,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 2.h,
            left: 4.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                '${_filteredComplaints.length} complaints shown',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
