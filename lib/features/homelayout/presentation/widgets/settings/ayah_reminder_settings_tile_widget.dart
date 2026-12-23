import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/config/routes/app_router.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_bloc.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_event.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_state.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/settings/settings_switch_tile_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/settings/settings_tile_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/reminder_interval_formatter.dart';
import 'package:material_ui/material_ui.dart';

class AyahReminderSettingsTileWidget extends StatelessWidget {
  const AyahReminderSettingsTileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomelayoutBloc, HomelayoutState>(
      buildWhen: (prev, curr) =>
          prev.adhanSettings.isAyahReminderEnabled !=
              curr.adhanSettings.isAyahReminderEnabled ||
          prev.adhanSettings.ayahReminderIntervalMinutes !=
              curr.adhanSettings.ayahReminderIntervalMinutes,
      builder: (context, state) {
        final isEnabled = state.adhanSettings.isAyahReminderEnabled;
        final intervalLabel = formatReminderInterval(
          context,
          state.adhanSettings.ayahReminderIntervalMinutes,
        );

        return Column(
          children: [
            SettingsTileWidget(
              title: context.strings.ayahReminderSettingsTileTitle,
              subtitle: isEnabled
                  ? context.strings.ayahReminderActiveWithInterval(
                      intervalLabel,
                    )
                  : context.strings.ayahReminderDisabledSubtitle,
              onTap: () {
                context.pushNamed(AppRoutes.ayahReminderSettings);
              },
            ),
            SettingsSwitchTileWidget(
              title: context.strings.ayahReminderSwitchLabel,
              value: isEnabled,
              onChanged: (val) {
                context.read<HomelayoutBloc>().add(
                  ToggleAyahReminderEvent(val),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
