
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/anonymous_toggle.dart';
import './widgets/description_input.dart';
import './widgets/issue_category_selector.dart';
import './widgets/location_section.dart';
import './widgets/media_capture_section.dart';
import './widgets/severity_selector.dart';

class ReportIssue extends StatefulWidget {
  const ReportIssue({Key? key}) : super(key: key);

  @override
  State<ReportIssue> createState() => _ReportIssueState();
}

class _ReportIssueState extends State<ReportIssue> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();

  // Form data
  String? _selectedCategory;
  String? _selectedSeverity;
  LatLng? _selectedLocation;
  String? _address;
  bool _isAnonymous = false;
  List<XFile> _capturedImages = [];
  List<String> _audioRecordings = [];

  // UI state
  bool _isSubmitting = false;
  String? _descriptionError;

  // Mock user data
  final Map<String, dynamic> _currentUser = {
    'id': 'user_001',
    'name': 'Rajesh Kumar',
    'email': 'rajesh.kumar@email.com',
    'phone': '+91 9876543210',
  };

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _onSeveritySelected(String severity) {
    setState(() {
      _selectedSeverity = severity;
    });
  }

  void _onLocationSelected(LatLng location, String address) {
    setState(() {
      _selectedLocation = location;
      _address = address;
    });
  }

  void _onAnonymousToggle(bool isAnonymous) {
    setState(() {
      _isAnonymous = isAnonymous;
    });
  }

  void _onImageAdded(XFile image) {
    setState(() {
      _capturedImages.add(image);
    });
  }

  void _onImageRemoved(XFile image) {
    setState(() {
      _capturedImages.remove(image);
    });
  }

  void _onAudioAdded(String audioPath) {
    setState(() {
      _audioRecordings.add(audioPath);
    });
  }

  void _onAudioRemoved(String audioPath) {
    setState(() {
      _audioRecordings.remove(audioPath);
    });
  }

  bool _validateForm() {
    bool isValid = true;

    // Reset errors
    setState(() {
      _descriptionError = null;
    });

    // Validate category
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select an issue category'),
          backgroundColor: AppTheme.lightTheme.colorScheme.error,
        ),
      );
      isValid = false;
    }

    // Validate description
    if (_descriptionController.text.trim().isEmpty) {
      setState(() {
        _descriptionError = 'Description is required';
      });
      isValid = false;
    } else if (_descriptionController.text.trim().length < 10) {
      setState(() {
        _descriptionError = 'Description must be at least 10 characters';
      });
      isValid = false;
    }

    // Validate location
    if (_selectedLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a location'),
          backgroundColor: AppTheme.lightTheme.colorScheme.error,
        ),
      );
      isValid = false;
    }

    // Validate severity
    if (_selectedSeverity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select severity level'),
          backgroundColor: AppTheme.lightTheme.colorScheme.error,
        ),
      );
      isValid = false;
    }

    return isValid;
  }

  Future<void> _submitComplaint() async {
    if (!_validateForm()) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // Generate complaint data
      final complaintId = 'CMP${DateTime.now().millisecondsSinceEpoch}';
      final complaintData = {
        'id': complaintId,
        'category': _selectedCategory,
        'description': _descriptionController.text.trim(),
        'severity': _selectedSeverity,
        'location': {
          'latitude': _selectedLocation!.latitude,
          'longitude': _selectedLocation!.longitude,
          'address': _address,
        },
        'isAnonymous': _isAnonymous,
        'images': _capturedImages.map((img) => img.path).toList(),
        'audioRecordings': _audioRecordings,
        'submittedBy': _isAnonymous ? null : _currentUser,
        'submittedAt': DateTime.now().toIso8601String(),
        'status': 'pending',
        'trackingNumber':
            'TRK${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
      };

      // Show success dialog
      _showSuccessDialog(complaintData);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to submit complaint. Please try again.'),
          backgroundColor: AppTheme.lightTheme.colorScheme.error,
          action: SnackBarAction(
            label: 'Retry',
            textColor: AppTheme.lightTheme.colorScheme.onError,
            onPressed: _submitComplaint,
          ),
        ),
      );
    } finally {
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  void _showSuccessDialog(Map<String, dynamic> complaintData) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.secondaryContainer
                    .withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'check_circle',
                color: AppTheme.lightTheme.colorScheme.secondaryContainer,
                size: 24,
              ),
            ),
            SizedBox(width: 3.w),
            Text('Complaint Submitted'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your complaint has been successfully submitted and is now being reviewed by municipal authorities.',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tracking Details',
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      Text(
                        'Complaint ID: ',
                        style: AppTheme.lightTheme.textTheme.bodySmall,
                      ),
                      Text(
                        complaintData['id'],
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.lightTheme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'Tracking Number: ',
                        style: AppTheme.lightTheme.textTheme.bodySmall,
                      ),
                      Text(
                        complaintData['trackingNumber'],
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.lightTheme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'You can track the progress of your complaint in the "My Reports" section.',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pushReplacementNamed(context, '/my-reports');
            },
            child: Text('View My Reports'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pushReplacementNamed(context, '/home-dashboard');
            },
            child: Text('Go to Dashboard'),
          ),
        ],
      ),
    );
  }

  void _cancelReport() {
    if (_selectedCategory != null ||
        _descriptionController.text.isNotEmpty ||
        _capturedImages.isNotEmpty ||
        _audioRecordings.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Discard Changes?'),
          content: Text(
              'You have unsaved changes. Are you sure you want to cancel?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Continue Editing'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back
              },
              child: Text(
                'Discard',
                style: TextStyle(
                  color: AppTheme.lightTheme.colorScheme.error,
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Report Issue'),
        leading: IconButton(
          onPressed: _cancelReport,
          icon: CustomIconWidget(
            iconName: 'close',
            color: AppTheme.lightTheme.colorScheme.onPrimary,
            size: 24,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isSubmitting ? null : _cancelReport,
            child: Text(
              'Cancel',
              style: TextStyle(
                color: AppTheme.lightTheme.colorScheme.onPrimary,
              ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.primary
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'report_problem',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 24,
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Report Municipal Issue',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Help improve your community by reporting infrastructure issues',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 3.h),

              // Issue Category
              IssueCategorySelector(
                selectedCategory: _selectedCategory,
                onCategorySelected: _onCategorySelected,
              ),

              SizedBox(height: 3.h),

              // Description
              DescriptionInput(
                controller: _descriptionController,
                errorText: _descriptionError,
              ),

              SizedBox(height: 3.h),

              // Media Capture
              MediaCaptureSection(
                capturedImages: _capturedImages,
                audioRecordings: _audioRecordings,
                onImageAdded: _onImageAdded,
                onImageRemoved: _onImageRemoved,
                onAudioAdded: _onAudioAdded,
                onAudioRemoved: _onAudioRemoved,
              ),

              SizedBox(height: 3.h),

              // Location
              LocationSection(
                selectedLocation: _selectedLocation,
                address: _address,
                onLocationSelected: _onLocationSelected,
              ),

              SizedBox(height: 3.h),

              // Severity
              SeveritySelector(
                selectedSeverity: _selectedSeverity,
                onSeveritySelected: _onSeveritySelected,
              ),

              SizedBox(height: 3.h),

              // Anonymous Toggle
              AnonymousToggle(
                isAnonymous: _isAnonymous,
                onToggle: _onAnonymousToggle,
              ),

              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: AppTheme.lightTheme.colorScheme.shadow,
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 6.h,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitComplaint,
              child: _isSubmitting
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.lightTheme.colorScheme.onPrimary,
                            ),
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Text('Submitting...'),
                      ],
                    )
                  : Text(
                      'Submit Complaint',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
