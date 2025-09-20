import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AnonymousToggle extends StatefulWidget {
  final bool isAnonymous;
  final Function(bool) onToggle;

  const AnonymousToggle({
    Key? key,
    required this.isAnonymous,
    required this.onToggle,
  }) : super(key: key);

  @override
  State<AnonymousToggle> createState() => _AnonymousToggleState();
}

class _AnonymousToggleState extends State<AnonymousToggle> {
  bool _showExplanation = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Anonymous Report',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      'Submit this complaint without revealing your identity',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: widget.isAnonymous,
                onChanged: widget.onToggle,
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Info Button
          GestureDetector(
            onTap: () {
              setState(() {
                _showExplanation = !_showExplanation;
              });
            },
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'info_outline',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 16,
                ),
                SizedBox(width: 2.w),
                Text(
                  _showExplanation ? 'Hide Details' : 'Learn More',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 1.w),
                CustomIconWidget(
                  iconName: _showExplanation ? 'expand_less' : 'expand_more',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 16,
                ),
              ],
            ),
          ),

          // Explanation
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _showExplanation ? null : 0,
            child: _showExplanation
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 2.h),
                      Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          color: widget.isAnonymous
                              ? AppTheme.lightTheme.colorScheme.primary
                                  .withValues(alpha: 0.1)
                              : AppTheme.lightTheme.colorScheme.tertiary
                                  .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CustomIconWidget(
                                  iconName: widget.isAnonymous
                                      ? 'visibility_off'
                                      : 'visibility',
                                  color: widget.isAnonymous
                                      ? AppTheme.lightTheme.colorScheme.primary
                                      : AppTheme
                                          .lightTheme.colorScheme.tertiary,
                                  size: 20,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  widget.isAnonymous
                                      ? 'Anonymous Mode'
                                      : 'Public Mode',
                                  style: AppTheme
                                      .lightTheme.textTheme.labelLarge
                                      ?.copyWith(
                                    color: widget.isAnonymous
                                        ? AppTheme
                                            .lightTheme.colorScheme.primary
                                        : AppTheme
                                            .lightTheme.colorScheme.tertiary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                            if (widget.isAnonymous) ...[
                              _buildBulletPoint(
                                  'Your name and contact details will not be shared'),
                              _buildBulletPoint(
                                  'You can still track your complaint with the reference number'),
                              _buildBulletPoint(
                                  'Officials cannot contact you directly for clarification'),
                              _buildBulletPoint(
                                  'Updates will be available through the app only'),
                            ] else ...[
                              _buildBulletPoint(
                                  'Your name will be visible to municipal officials'),
                              _buildBulletPoint(
                                  'Officials can contact you for additional information'),
                              _buildBulletPoint(
                                  'You may receive direct updates via phone/email'),
                              _buildBulletPoint(
                                  'Faster resolution due to direct communication'),
                            ],
                          ],
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 0.5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 0.8.h, right: 2.w),
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: widget.isAnonymous
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.tertiary,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
