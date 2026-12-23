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

class SalawatSettingsTileWidget extends StatelessWidget {
  const SalawatSettingsTileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomelayoutBloc, HomelayoutState>(
      buildWhen: (prev, curr) =>
          prev.adhanSettings.isSalawatReminderEnabled !=
              curr.adhanSettings.isSalawatReminderEnabled ||
          prev.adhanSettings.salawatReminderIntervalMinutes !=
              curr.adhanSettings.salawatReminderIntervalMinutes,
      builder: (context, state) {
        final isSalawatEnabled = state.adhanSettings.isSalawatReminderEnabled;
        final intervalLabel = formatReminderInterval(
          context,
          state.adhanSettings.salawatReminderIntervalMinutes,
        );

        return Column(
          children: [
            SettingsTileWidget(
              title: context.strings.salawatReminderTitle,
              subtitle: isSalawatEnabled
                  ? context.strings.salawatReminderActiveWithInterval(
                      intervalLabel,
                    )
                  : context.strings.salawatReminderDisabledSubtitle,
              onTap: () {
                context.pushNamed(AppRoutes.salawatSettings);
              },
            ),
            SettingsSwitchTileWidget(
              title: context.strings.salawatReminderSwitchLabel,
              value: isSalawatEnabled,
              onChanged: (val) {
                context.read<HomelayoutBloc>().add(
                  ToggleSalawatReminderEvent(val),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
