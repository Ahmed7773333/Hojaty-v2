import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_bloc.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_event.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_state.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/settings/settings_switch_tile_widget.dart';
import 'package:material_ui/material_ui.dart';

class AyahReminderSettingsTileWidget extends StatelessWidget {
  const AyahReminderSettingsTileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomelayoutBloc, HomelayoutState>(
      buildWhen: (prev, curr) =>
          prev.adhanSettings.isAyahReminderEnabled !=
          curr.adhanSettings.isAyahReminderEnabled,
      builder: (context, state) {
        final isEnabled = state.adhanSettings.isAyahReminderEnabled;

        return SettingsSwitchTileWidget(
          title: context.strings.ayahReminderSwitchLabel,
          subtitle: isEnabled
              ? context.strings.ayahReminderActiveSubtitle
              : context.strings.ayahReminderDisabledSubtitle,
          value: isEnabled,
          onChanged: (val) {
            context.read<HomelayoutBloc>().add(ToggleAyahReminderEvent(val));
          },
        );
      },
    );
  }
}

