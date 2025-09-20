import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DescriptionInput extends StatefulWidget {
  final TextEditingController controller;
  final String? errorText;

  const DescriptionInput({
    Key? key,
    required this.controller,
    this.errorText,
  }) : super(key: key);

  @override
  State<DescriptionInput> createState() => _DescriptionInputState();
}

class _DescriptionInputState extends State<DescriptionInput> {
  final int maxLength = 500;
  bool _isListening = false;

  void _toggleVoiceInput() {
    setState(() {
      _isListening = !_isListening;
    });

    // Simulate voice input toggle
    if (_isListening) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Voice input started. Speak now...'),
          duration: Duration(seconds: 2),
          backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Description *',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: _toggleVoiceInput,
              child: Container(
                padding: EdgeInsets.all(1.w),
                decoration: BoxDecoration(
                  color: _isListening
                      ? AppTheme.lightTheme.colorScheme.error
                          .withValues(alpha: 0.1)
                      : AppTheme.lightTheme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _isListening
                        ? AppTheme.lightTheme.colorScheme.error
                        : AppTheme.lightTheme.colorScheme.outline,
                  ),
                ),
                child: CustomIconWidget(
                  iconName: _isListening ? 'mic' : 'mic_none',
                  color: _isListening
                      ? AppTheme.lightTheme.colorScheme.error
                      : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        TextField(
          controller: widget.controller,
          maxLines: 4,
          maxLength: maxLength,
          decoration: InputDecoration(
            hintText: 'Describe the issue in detail (English/Hindi)...',
            errorText: widget.errorText,
            counterStyle: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        SizedBox(height: 0.5.h),
        Text(
          'Tip: Include specific details like location landmarks, time of occurrence, and severity.',
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
