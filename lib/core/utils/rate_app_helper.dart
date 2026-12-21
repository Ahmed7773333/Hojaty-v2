import 'package:material_ui/material_ui.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/rate_app_dialog.dart';
import 'package:hojaty/core/local/user_hive_helper.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';

/// Handles daily rate-app prompt throttling and store listing redirection.
class RateAppHelper {
  RateAppHelper._();

  static String _todayKey() {
    final now = DateTime.now();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    return '${now.year}-$month-$day';
  }

  static bool shouldPromptToday() {
    if (UserHiveHelper.getHasRatedApp()) {
      return false;
    }
    final lastDate = UserHiveHelper.getLastRatePromptDate();
    if (lastDate == null) {
      return false;
    }
    return lastDate != _todayKey();
  }

  static void markPromptedToday() {
    UserHiveHelper.setLastRatePromptDate(_todayKey());
  }

  static void markAsRated() {
    UserHiveHelper.setHasRatedApp(true);
  }

  static Future<void> openStoreForRating() async {
    markAsRated();
    try {
      await InAppReview.instance.openStoreListing(
        appStoreId: AppShareHelper.iosAppStoreId,
      );
    } catch (_) {
      final uri = Uri.parse(AppShareHelper.appStoreUrl);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> maybeShowDailyRateDialog(BuildContext context) async {
    if (UserHiveHelper.getHasRatedApp()) return;
    if (UserHiveHelper.getLastRatePromptDate() == null) {
      // Skip on the first app open; seed today's date so the prompt starts on a subsequent day.
      markPromptedToday();
      return;
    }
    if (!shouldPromptToday() || !context.mounted) return;
    markPromptedToday();
    await showDialog<void>(
      context: context,
      builder: (_) => const RateAppDialog(),
    );
  }
}
