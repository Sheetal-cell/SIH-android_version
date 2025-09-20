import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class FilterBottomSheetWidget extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onFiltersApplied;

  const FilterBottomSheetWidget({
    Key? key,
    required this.currentFilters,
    required this.onFiltersApplied,
  }) : super(key: key);

  @override
  State<FilterBottomSheetWidget> createState() =>
      _FilterBottomSheetWidgetState();
}

class _FilterBottomSheetWidgetState extends State<FilterBottomSheetWidget> {
  late Map<String, dynamic> _filters;

  final List<String> _sortOptions = [
    'Date (Newest First)',
    'Date (Oldest First)',
    'Status',
    'Priority',
  ];

  final List<String> _statusOptions = [
    'All',
    'Submitted',
    'In Progress',
    'Resolved',
    'Draft',
  ];

  final List<String> _categoryOptions = [
    'All',
    'Potholes',
    'Street Lights',
    'Dustbins',
    'Water Supply',
    'Drainage',
    'Others',
  ];

  @override
  void initState() {
    super.initState();
    _filters = Map<String, dynamic>.from(widget.currentFilters);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: EdgeInsets.only(top: 2.h),
            width: 10.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: AppTheme.neutralLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Container(
            padding: EdgeInsets.all(4.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Reports',
                  style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: _clearAllFilters,
                  child: Text(
                    'Clear All',
                    style: TextStyle(
                      color: AppTheme.errorLight,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sort By Section
                  _buildSectionTitle('Sort By'),
                  SizedBox(height: 1.h),
                  _buildSortOptions(),

                  SizedBox(height: 3.h),

                  // Status Section
                  _buildSectionTitle('Status'),
                  SizedBox(height: 1.h),
                  _buildStatusOptions(),

                  SizedBox(height: 3.h),

                  // Category Section
                  _buildSectionTitle('Category'),
                  SizedBox(height: 1.h),
                  _buildCategoryOptions(),

                  SizedBox(height: 3.h),

                  // Date Range Section
                  _buildSectionTitle('Date Range'),
                  SizedBox(height: 1.h),
                  _buildDateRangeOptions(),

                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ),

          // Apply Button
          Container(
            padding: EdgeInsets.all(4.w),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _applyFilters,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Apply Filters',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppTheme.lightTheme.primaryColor,
      ),
    );
  }

  Widget _buildSortOptions() {
    return Column(
      children: _sortOptions.map((option) {
        final isSelected = _filters['sortBy'] == option;
        return Container(
          margin: EdgeInsets.only(bottom: 1.h),
          child: InkWell(
            onTap: () => setState(() => _filters['sortBy'] = option),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.lightTheme.primaryColor
                      : AppTheme.borderLight,
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: isSelected
                        ? 'radio_button_checked'
                        : 'radio_button_unchecked',
                    color: isSelected
                        ? AppTheme.lightTheme.primaryColor
                        : AppTheme.neutralLight,
                    size: 5.w,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    option,
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? AppTheme.lightTheme.primaryColor
                          : AppTheme.textMediumEmphasisLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStatusOptions() {
    return Wrap(
      spacing: 2.w,
      runSpacing: 1.h,
      children: _statusOptions.map((status) {
        final isSelected = _filters['status'] == status;
        return InkWell(
          onTap: () => setState(() => _filters['status'] = status),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.lightTheme.primaryColor
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? AppTheme.lightTheme.primaryColor
                    : AppTheme.borderLight,
              ),
            ),
            child: Text(
              status,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: isSelected
                    ? Colors.white
                    : AppTheme.textMediumEmphasisLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCategoryOptions() {
    return Wrap(
      spacing: 2.w,
      runSpacing: 1.h,
      children: _categoryOptions.map((category) {
        final isSelected = _filters['category'] == category;
        return InkWell(
          onTap: () => setState(() => _filters['category'] = category),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.secondaryLight : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color:
                    isSelected ? AppTheme.secondaryLight : AppTheme.borderLight,
              ),
            ),
            child: Text(
              category,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: isSelected
                    ? Colors.white
                    : AppTheme.textMediumEmphasisLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDateRangeOptions() {
    final List<String> dateRanges = [
      'All Time',
      'Last 7 Days',
      'Last 30 Days',
      'Last 3 Months',
      'Custom Range',
    ];

    return Column(
      children: dateRanges.map((range) {
        final isSelected = _filters['dateRange'] == range;
        return Container(
          margin: EdgeInsets.only(bottom: 1.h),
          child: InkWell(
            onTap: () => setState(() => _filters['dateRange'] = range),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.secondaryLight.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.secondaryLight
                      : AppTheme.borderLight,
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: isSelected
                        ? 'radio_button_checked'
                        : 'radio_button_unchecked',
                    color: isSelected
                        ? AppTheme.secondaryLight
                        : AppTheme.neutralLight,
                    size: 5.w,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    range,
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? AppTheme.secondaryLight
                          : AppTheme.textMediumEmphasisLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _clearAllFilters() {
    setState(() {
      _filters = {
        'sortBy': 'Date (Newest First)',
        'status': 'All',
        'category': 'All',
        'dateRange': 'All Time',
      };
    });
  }

  void _applyFilters() {
    widget.onFiltersApplied(_filters);
    Navigator.pop(context);
  }
}
