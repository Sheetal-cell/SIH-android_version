import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RatingFeedbackWidget extends StatefulWidget {
  final bool isResolved;
  final int? existingRating;
  final String? existingFeedback;
  final Function(int rating, String feedback)? onSubmitFeedback;

  const RatingFeedbackWidget({
    Key? key,
    required this.isResolved,
    this.existingRating,
    this.existingFeedback,
    this.onSubmitFeedback,
  }) : super(key: key);

  @override
  State<RatingFeedbackWidget> createState() => _RatingFeedbackWidgetState();
}

class _RatingFeedbackWidgetState extends State<RatingFeedbackWidget> {
  int _selectedRating = 0;
  final TextEditingController _feedbackController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.existingRating != null) {
      _selectedRating = widget.existingRating!;
    }
    if (widget.existingFeedback != null) {
      _feedbackController.text = widget.existingFeedback!;
    }
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback() async {
    if (_selectedRating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a rating')),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call

      if (widget.onSubmitFeedback != null) {
        widget.onSubmitFeedback!(_selectedRating, _feedbackController.text);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thank you for your feedback!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Failed to submit feedback. Please try again.')),
      );
    } finally {
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isResolved) {
      return const SizedBox.shrink();
    }

    final bool hasExistingFeedback = widget.existingRating != null;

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
                iconName: 'star',
                size: 20,
                color: AppTheme.warningLight,
              ),
              SizedBox(width: 2.w),
              Text(
                hasExistingFeedback ? 'Your Feedback' : 'Rate This Resolution',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.primaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          if (hasExistingFeedback) ...[
            _buildExistingFeedback(),
          ] else ...[
            _buildRatingForm(),
          ],
        ],
      ),
    );
  }

  Widget _buildExistingFeedback() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Your Rating: ',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: List.generate(5, (index) {
                return CustomIconWidget(
                  iconName:
                      index < widget.existingRating! ? 'star' : 'star_border',
                  size: 20,
                  color: AppTheme.warningLight,
                );
              }),
            ),
            SizedBox(width: 2.w),
            Text(
              '${widget.existingRating}/5',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        if (widget.existingFeedback != null &&
            widget.existingFeedback!.isNotEmpty) ...[
          SizedBox(height: 2.h),
          Text(
            'Your Comment:',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 1.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.primaryContainer
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline,
                width: 1,
              ),
            ),
            child: Text(
              widget.existingFeedback!,
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRatingForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'How satisfied are you with the resolution?',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            final starIndex = index + 1;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedRating = starIndex;
                });
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 1.w),
                child: CustomIconWidget(
                  iconName:
                      starIndex <= _selectedRating ? 'star' : 'star_border',
                  size: 32,
                  color: AppTheme.warningLight,
                ),
              ),
            );
          }),
        ),
        if (_selectedRating > 0) ...[
          SizedBox(height: 1.h),
          Center(
            child: Text(
              _getRatingText(_selectedRating),
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
        SizedBox(height: 3.h),
        Text(
          'Additional Comments (Optional)',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 1.h),
        TextField(
          controller: _feedbackController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Share your experience with the resolution process...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        SizedBox(height: 3.h),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : _submitFeedback,
            child: _isSubmitting
                ? SizedBox(
                    width: 5.w,
                    height: 5.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.lightTheme.colorScheme.onPrimary,
                      ),
                    ),
                  )
                : Text('Submit Feedback'),
          ),
        ),
      ],
    );
  }

  String _getRatingText(int rating) {
    switch (rating) {
      case 1:
        return 'Very Dissatisfied';
      case 2:
        return 'Dissatisfied';
      case 3:
        return 'Neutral';
      case 4:
        return 'Satisfied';
      case 5:
        return 'Very Satisfied';
      default:
        return '';
    }
  }
}
