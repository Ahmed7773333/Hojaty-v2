import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:upgrader/upgrader.dart';
import 'package:hojaty/config/routes/app_router.dart';
import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/core/local/user_hive_helper.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/local_notification_service.dart';
import 'package:hojaty/core/utils/rate_app_helper.dart';
import 'package:hojaty/features/homelayout/data/services/prayer_widget_service.dart';
import 'package:hojaty/features/homelayout/domain/repositories/prayer_widget_repository.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_bloc.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_event.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_state.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/athkar/athkar_grid_view.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/app_upgrader_messages.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/exit_app_dialog.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_bottom_nav_bar_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_desktop_nav_rail_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_dashboard_view.dart';
import 'package:hojaty/hojaty_app.dart';
import 'package:hojaty/shared/widgets/app_mini_player_widget.dart';
import 'package:hojaty/features/hifz/presentation/screens/hifz_hub_screen.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/quran/quran_tab_view.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/settings/settings_tab_view.dart';

class HomelayoutPage extends StatefulWidget {
  const HomelayoutPage({super.key});

  @override
  State<HomelayoutPage> createState() => _HomelayoutPageState();
}

class _HomelayoutPageState extends State<HomelayoutPage>
    with WidgetsBindingObserver {
  static const List<Widget> _tabViews = [
    HomeDashboardView(),
    QuranTabView(),
    HifzHubScreen(),
    AthkarGridView(),
    // OccasionsTabView(),
    SettingsTabView(),
  ];

  final List<bool> _visitedTabs = <bool>[true, false, false, false, false];
  late final Upgrader _upgrader;
  bool _isUpdatePromptScheduled = false;
  StreamSubscription<Uri?>? _widgetClickSubscription;
  bool _isOpeningWidgetRoute = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    final widgetRepository = injector<PrayerWidgetRepository>();
    _widgetClickSubscription = widgetRepository.widgetClickStream.listen(
      _handleWidgetUri,
    );

    final lang = UserHiveHelper.getUser()?.language ?? 'ar';
    _upgrader = Upgrader(
      languageCode: lang,
      durationUntilAlertAgain: const Duration(days: 1),
      messages: AppUpgraderMessages(code: lang),
      willDisplayUpgrade:
          ({
            required bool display,
            String? installedVersion,
            UpgraderVersionInfo? versionInfo,
          }) {
            if (display) {
              _isUpdatePromptScheduled = true;
            }
          },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final initialUri = await widgetRepository.getInitialWidgetLaunchUri();
      if (!mounted) return;
      if (initialUri != null) {
        _handleWidgetUri(initialUri);
      }

      final granted = await LocalNotificationService.requestPermission();
      if (!mounted) return;
      if (granted) {
        context.read<HomelayoutBloc>().add(const LoadHomelayoutEvent());
      }

      // Allow UpgradeAlert to check the store first so dialogs do not stack.
      await Future<void>.delayed(const Duration(seconds: 2));
      if (!mounted) return;

      final isCurrentRoute = ModalRoute.of(context)?.isCurrent ?? false;
      if (!_isUpdatePromptScheduled && isCurrentRoute) {
        await RateAppHelper.maybeShowDailyRateDialog(context);
      }
    });
  }

  @override
  void dispose() {
    _widgetClickSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      context.read<HomelayoutBloc>().add(const RefreshPrayerTimesEvent());
    }
  }

  void _handleWidgetUri(Uri? uri) {
    if (!mounted || uri == null) return;
    if (uri.scheme != PrayerWidgetService.deepLinkScheme ||
        uri.host != PrayerWidgetService.deepLinkPrayerTimesHost) {
      return;
    }
    if (_isOpeningWidgetRoute) return;
    _isOpeningWidgetRoute = true;
    final navigator = HojatyApp.navigatorKey.currentState;
    if (navigator == null) {
      _isOpeningWidgetRoute = false;
      return;
    }
    navigator.pushNamed(AppRoutes.prayerTimes).whenComplete(() {
      _isOpeningWidgetRoute = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomelayoutBloc, HomelayoutState>(
      buildWhen: (prev, curr) => prev.currentTabIndex != curr.currentTabIndex,
      builder: (context, state) {
        final currentIndex = state.currentTabIndex;
        if (currentIndex >= 0 && currentIndex < _visitedTabs.length) {
          _visitedTabs[currentIndex] = true;
        }

        final isMacOS = !kIsWeb && Platform.isMacOS;
        final indexedBody = IndexedStack(
          index: currentIndex,
          children: [
            for (int i = 0; i < _tabViews.length; i++)
              _visitedTabs[i] ? _tabViews[i] : const SizedBox.shrink(),
          ],
        );

        final adaptiveShell = LayoutBuilder(
          builder: (context, constraints) {
            final isDesktopWidth = constraints.maxWidth >= 760;
            if (!isDesktopWidth) {
              return Scaffold(
                extendBody: context.isLiquidGlassEnabled,
                body: indexedBody,
                bottomNavigationBar: BackdropGroup(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppMiniPlayerWidget(),
                      HomeBottomNavBarWidget(
                        currentIndex: currentIndex,
                        onTabSelected: (index) {
                          context.read<HomelayoutBloc>().add(
                            ChangeBottomNavTabEvent(index),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }

            final isExtendedRail = constraints.maxWidth >= 1100;
            return Scaffold(
              body: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HomeDesktopNavRailWidget(
                    currentIndex: currentIndex,
                    isExtended: isExtendedRail,
                    onTabSelected: (index) {
                      context.read<HomelayoutBloc>().add(
                        ChangeBottomNavTabEvent(index),
                      );
                    },
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: 1120,
                              ),
                              child: indexedBody,
                            ),
                          ),
                        ),
                        const AppMiniPlayerWidget(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );

        if (isMacOS) {
          final strings = context.strings;
          return PlatformMenuBar(
            menus: [
              PlatformMenu(
                label: strings.anaOsalyTitle,
                menus: [
                  PlatformMenuItem(
                    label: strings.navMore,
                    shortcut: const SingleActivator(
                      LogicalKeyboardKey.comma,
                      meta: true,
                    ),
                    onSelected: () {
                      context.read<HomelayoutBloc>().add(
                        const ChangeBottomNavTabEvent(4),
                      );
                    },
                  ),
                  if (PlatformProvidedMenuItem.hasMenu(
                    PlatformProvidedMenuItemType.quit,
                  ))
                    const PlatformProvidedMenuItem(
                      type: PlatformProvidedMenuItemType.quit,
                    ),
                ],
              ),
              PlatformMenu(
                label: strings.navHome,
                menus: [
                  PlatformMenuItem(
                    label: strings.navHome,
                    shortcut: const SingleActivator(
                      LogicalKeyboardKey.digit1,
                      meta: true,
                    ),
                    onSelected: () => context.read<HomelayoutBloc>().add(
                      const ChangeBottomNavTabEvent(0),
                    ),
                  ),
                  PlatformMenuItem(
                    label: strings.navQuran,
                    shortcut: const SingleActivator(
                      LogicalKeyboardKey.digit2,
                      meta: true,
                    ),
                    onSelected: () => context.read<HomelayoutBloc>().add(
                      const ChangeBottomNavTabEvent(1),
                    ),
                  ),
                  PlatformMenuItem(
                    label: strings.navHifz,
                    shortcut: const SingleActivator(
                      LogicalKeyboardKey.digit3,
                      meta: true,
                    ),
                    onSelected: () => context.read<HomelayoutBloc>().add(
                      const ChangeBottomNavTabEvent(2),
                    ),
                  ),
                  PlatformMenuItem(
                    label: strings.navAthkar,
                    shortcut: const SingleActivator(
                      LogicalKeyboardKey.digit4,
                      meta: true,
                    ),
                    onSelected: () => context.read<HomelayoutBloc>().add(
                      const ChangeBottomNavTabEvent(3),
                    ),
                  ),
                  PlatformMenuItem(
                    label: strings.navMore,
                    shortcut: const SingleActivator(
                      LogicalKeyboardKey.digit5,
                      meta: true,
                    ),
                    onSelected: () => context.read<HomelayoutBloc>().add(
                      const ChangeBottomNavTabEvent(4),
                    ),
                  ),
                ],
              ),
            ],
            child: adaptiveShell,
          );
        }

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) async {
            if (didPop) return;
            if (currentIndex != 0) {
              context.read<HomelayoutBloc>().add(
                const ChangeBottomNavTabEvent(0),
              );
            } else {
              final shouldExit = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => const ExitAppDialog(),
              );
              if (shouldExit == true) {
                SystemNavigator.pop();
              }
            }
          },
          child: UpgradeAlert(
            upgrader: _upgrader,
            barrierDismissible: true,
            child: adaptiveShell,
          ),
        );
      },
    );
  }
}

// ==========================================
// ARCHIVED ORIGINAL HOMELAYOUT CODE
// ==========================================
// class HomelayoutView extends StatelessWidget {
//   const HomelayoutView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Homelayout')),
//       body: Center(
//         child: BlocBuilder<HomelayoutBloc, HomelayoutState>(
//           builder: (context, state) {
//             switch (state.status) {
//               case HomelayoutStatus.initial:
//               case HomelayoutStatus.loading:
//                 return const CircularProgressIndicator();
//               case HomelayoutStatus.loaded:
//                 return const Text('Data Loaded ✅');
//               case HomelayoutStatus.error:
//                 return Text('Error: ${state.message}');
//             }
//           },
//         ),
//       ),
//        floatingActionButton: FloatingActionButton(
//         onPressed: () => context.read<HomelayoutBloc>().add(LoadHomelayoutEvent()),
//         child: const Icon(Icons.refresh),
//        ),
//     );
//   }
// }
