import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_bloc.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_event.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_state.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/ayah_reminder/ayah_reminder_hero_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/ayah_reminder/ayah_reminder_preview_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/ayah_reminder/ayah_reminder_toggle_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/settings/settings_page_header_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/reminder_interval_card_widget.dart';
import 'package:material_ui/material_ui.dart';

class AyahReminderSettingsPage extends StatelessWidget {
  static const List<int> ayahIntervalOptions = [
    30,
    60,
    90,
    120,
    150,
    180,
    210,
    240,
    270,
    300,
    330,
    360,
  ];

  const AyahReminderSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      body: LiquidGlassBackdrop(
        child: Column(
          children: [
            SettingsPageHeaderWidget(
              title: context.strings.ayahReminderSettingsTitle,
              subtitle: context.strings.ayahReminderSettingsSubtitle,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 20.w,
                  vertical: 16.h,
                ),
                child: BlocBuilder<HomelayoutBloc, HomelayoutState>(
                  buildWhen: (prev, curr) =>
                      prev.adhanSettings.isAyahReminderEnabled !=
                          curr.adhanSettings.isAyahReminderEnabled ||
                      prev.adhanSettings.ayahReminderIntervalMinutes !=
                          curr.adhanSettings.ayahReminderIntervalMinutes,
                  builder: (context, state) {
                    final isEnabled = state.adhanSettings.isAyahReminderEnabled;
                    final intervalMinutes =
                        state.adhanSettings.ayahReminderIntervalMinutes;

                    return Column(
                      children: [
                        const AyahReminderHeroCardWidget(),
                        16.ver,
                        AyahReminderToggleCardWidget(
                          isEnabled: isEnabled,
                          intervalMinutes: intervalMinutes,
                          onChanged: (val) {
                            context.read<HomelayoutBloc>().add(
                              ToggleAyahReminderEvent(val),
                            );
                          },
                        ),
                        16.ver,
                        ReminderIntervalCardWidget(
                          intervalOptions: ayahIntervalOptions,
                          selectedMinutes: intervalMinutes,
                          isEnabled: isEnabled,
                          onSelected: (minutes) {
                            context.read<HomelayoutBloc>().add(
                              ChangeAyahReminderIntervalEvent(minutes),
                            );
                          },
                        ),
                        16.ver,
                        const AyahReminderPreviewCardWidget(),
                        28.ver,
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
