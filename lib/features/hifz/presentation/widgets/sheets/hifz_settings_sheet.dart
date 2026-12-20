import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_pace_mode.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_state.dart';
import 'package:hojaty/features/hifz/presentation/screens/audio_storage_sheet.dart';
import 'package:hojaty/features/hifz/presentation/widgets/hifz_reciter_picker_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

class HifzSettingsSheet extends StatelessWidget {
  const HifzSettingsSheet({super.key});

  String _paceLabel(BuildContext context, HifzPaceMode mode) {
    switch (mode) {
      case HifzPaceMode.relaxed:
        return context.strings.hifzPaceRelaxed;
      case HifzPaceMode.balanced:
        return context.strings.hifzPaceBalanced;
      case HifzPaceMode.intensive:
        return context.strings.hifzPaceIntensive;
    }
  }

  String _anchorLabel(BuildContext context, HifzReminderMode mode) {
    switch (mode) {
      case HifzReminderMode.fixedTime:
        return context.strings.hifzAnchorFixed;
      case HifzReminderMode.afterFajr:
        return context.strings.hifzAnchorFajr;
      case HifzReminderMode.afterMaghrib:
        return context.strings.hifzAnchorMaghrib;
      case HifzReminderMode.afterIsha:
        return context.strings.hifzAnchorIsha;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocBuilder<HifzHubCubit, HifzHubState>(
      builder: (context, state) {
        final cubit = context.read<HifzHubCubit>();
        final settings = state.reminderSettings;
        final timeOfDay = TimeOfDay(
          hour: settings.reminderHour,
          minute: settings.reminderMinute,
        );

        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.86,
          ),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(26.r)),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 42.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkBorderUnselected
                            : AppColors.lightBorderUnselected,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ),
                  14.ver,
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.strings.hifzSettingsTitle,
                          style: context.textTheme.titleLarge?.copyWith(
                            color: isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.lightTextPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  12.ver,
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.record_voice_over_rounded,
                      color: AppColors.accentGold,
                    ),
                    title: Text(context.strings.hifzReciterPrefix('')),
                    subtitle: Text(
                      state.selectedReciter.localizedName(isArabic),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        backgroundColor: AppColors.transparent,
                        builder: (_) => HifzReciterPickerSheet(
                          selectedReciterId: state.selectedReciter.id,
                          onSelect: cubit.setReciter,
                        ),
                      );
                    },
                  ),
                  const Divider(),
                  Text(
                    context.strings.hifzPaceTitle,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.lightTextPrimary,
                    ),
                  ),
                  4.ver,
                  Text(
                    context.strings.hifzPaceSubtitle,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                  10.ver,
                  Row(
                    children: [
                      for (final mode in HifzPaceMode.values)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: ChoiceChip(
                              selected: settings.paceMode == mode,
                              onSelected: (_) => cubit.updatePaceMode(mode),
                              selectedColor: isDark
                                  ? AppColors.accentGold
                                  : AppColors.primaryDark,
                              label: Center(
                                child: Text(
                                  _paceLabel(context, mode),
                                  style: context.textTheme.labelMedium
                                      ?.copyWith(
                                        color: settings.paceMode == mode
                                            ? (isDark
                                                  ? AppColors.primaryDarkHeader
                                                  : AppColors.white)
                                            : (isDark
                                                  ? AppColors.darkTextPrimary
                                                  : AppColors.lightTextPrimary),
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  14.ver,
                  const Divider(),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.accentGoldExtraLight,
                    title: Text(context.strings.hifzDailyReminderTitle),
                    subtitle: Text(context.strings.hifzDailyReminderSubtitle),
                    value: settings.dailyReminderEnabled,
                    onChanged: (val) => cubit.updateReminderSettings(
                      settings.copyWith(dailyReminderEnabled: val),
                    ),
                  ),
                  if (settings.dailyReminderEnabled) ...[
                    6.ver,
                    Text(
                      context.strings.hifzReminderAnchorLabel,
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    8.ver,
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 6.h,
                      children: [
                        for (final mode in HifzReminderMode.values)
                          ChoiceChip(
                            selected: settings.reminderMode == mode,
                            onSelected: (_) => cubit.updateReminderSettings(
                              settings.copyWith(reminderMode: mode),
                            ),
                            selectedColor: AppColors.accentGold,
                            label: Text(
                              _anchorLabel(context, mode),
                              style: context.textTheme.labelMedium?.copyWith(
                                color: settings.reminderMode == mode
                                    ? AppColors.primaryDarkHeader
                                    : (isDark
                                          ? AppColors.darkTextPrimary
                                          : AppColors.lightTextPrimary),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (settings.reminderMode == HifzReminderMode.fixedTime)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.access_time_rounded,
                          color: AppColors.accentGold,
                        ),
                        title: Text(context.strings.hifzReminderTimeLabel),
                        subtitle: Text(timeOfDay.format(context)),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: timeOfDay,
                          );
                          if (picked != null) {
                            await cubit.updateReminderSettings(
                              settings.copyWith(
                                reminderHour: picked.hour,
                                reminderMinute: picked.minute,
                              ),
                            );
                          }
                        },
                      ),
                  ],
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.white,
                    title: Text(context.strings.hifzReviewAlertTitle),
                    subtitle: Text(context.strings.hifzReviewAlertSubtitle),
                    value: settings.reviewAlertEnabled,
                    onChanged: (val) => cubit.updateReminderSettings(
                      settings.copyWith(reviewAlertEnabled: val),
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.white,
                    title: Text(context.strings.hifzStreakSaverTitle),
                    subtitle: Text(context.strings.hifzStreakSaverSubtitle),
                    value: settings.streakSaverEnabled,
                    onChanged: (val) => cubit.updateReminderSettings(
                      settings.copyWith(streakSaverEnabled: val),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.download_for_offline_outlined,
                      color: AppColors.accentGold,
                    ),
                    title: Text(context.strings.hifzAudioStorageTitle),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).pop();
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: AppColors.transparent,
                        builder: (_) => const AudioStorageSheet(),
                      );
                    },
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.share_outlined,
                      color: AppColors.accentGold,
                    ),
                    title: Text(context.strings.hifzShareProgress),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      final active = state.activeSummary;
                      final pct = active?.progressPercent ?? 0;
                      SharePlus.instance.share(
                        ShareParams(
                          text:
                              '${context.strings.hifzPlanProgressLabel}: $pct% 🔥 (${state.streakDays})',
                          sharePositionOrigin:
                              AppShareHelper.sharePositionOriginFor(context),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
