import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../theme/app_colors.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionText;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionText,
    this.onAction,
  });

  /// Pre-built empty states
  factory EmptyState.noAppointments({VoidCallback? onAction}) => EmptyState(
        icon: Iconsax.calendar,
        title: 'No Appointments',
        subtitle: 'You don\'t have any appointments yet.\nBook one to get started!',
        actionText: 'Book Appointment',
        onAction: onAction,
      );

  factory EmptyState.noReports({VoidCallback? onAction}) => EmptyState(
        icon: Iconsax.document,
        title: 'No Reports',
        subtitle: 'Your health library is empty.\nUpload your first report!',
        actionText: 'Upload Report',
        onAction: onAction,
      );

  factory EmptyState.noMessages() => const EmptyState(
        icon: Iconsax.message,
        title: 'Start a Conversation',
        subtitle: 'Ask me anything about your health.\nI\'m here to help!',
      );

  factory EmptyState.error({VoidCallback? onRetry}) => EmptyState(
        icon: Iconsax.warning_2,
        title: 'Something went wrong',
        subtitle: 'Please try again later.',
        actionText: 'Retry',
        onAction: onRetry,
      );

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primary.withAlpha(18),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 36,
                color: AppColors.primary.withAlpha(130),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                    height: 1.5,
                  ),
              textAlign: TextAlign.center,
            ),
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onAction,
                child: Text(actionText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
