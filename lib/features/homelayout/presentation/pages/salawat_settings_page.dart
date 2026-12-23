import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_bloc.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_event.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_state.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/salawat/salawat_hero_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/salawat/salawat_preview_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/salawat/salawat_sound_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/salawat/salawat_test_button_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/salawat/salawat_toggle_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/settings/settings_page_header_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/reminder_interval_card_widget.dart';
import 'package:material_ui/material_ui.dart';

class SalawatSettingsPage extends StatelessWidget {
  static const List<int> salawatIntervalOptions = [60, 120, 180, 240, 300, 360];

  const SalawatSettingsPage({super.key});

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
              title: context.strings.salawatSettingsTitle,
              subtitle: context.strings.salawatSettingsSubtitle,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: BlocBuilder<HomelayoutBloc, HomelayoutState>(
                  buildWhen: (prev, curr) =>
                      prev.adhanSettings.isSalawatReminderEnabled !=
                          curr.adhanSettings.isSalawatReminderEnabled ||
                      prev.adhanSettings.salawatReminderIntervalMinutes !=
                          curr.adhanSettings.salawatReminderIntervalMinutes,
                  builder: (context, state) {
                    final isEnabled =
                        state.adhanSettings.isSalawatReminderEnabled;
                    final intervalMinutes =
                        state.adhanSettings.salawatReminderIntervalMinutes;

                    return Column(
                      children: [
                        const SalawatHeroCardWidget(),
                        16.ver,
                        SalawatToggleCardWidget(
                          isEnabled: isEnabled,
                          intervalMinutes: intervalMinutes,
                          onChanged: (val) {
                            context.read<HomelayoutBloc>().add(
                              ToggleSalawatReminderEvent(val),
                            );
                          },
                        ),
                        16.ver,
                        ReminderIntervalCardWidget(
                          intervalOptions: salawatIntervalOptions,
                          selectedMinutes: intervalMinutes,
                          isEnabled: isEnabled,
                          onSelected: (minutes) {
                            context.read<HomelayoutBloc>().add(
                              ChangeSalawatReminderIntervalEvent(minutes),
                            );
                          },
                        ),
                        16.ver,
                        const SalawatSoundCardWidget(),
                        16.ver,
                        const SalawatPreviewCardWidget(),
                        20.ver,
                        const SalawatTestButtonWidget(),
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
