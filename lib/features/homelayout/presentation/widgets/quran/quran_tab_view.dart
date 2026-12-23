import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/quran/quran_qirat_card_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/quran/quran_tab_header_widget.dart';
import 'package:hojaty/features/quran/domain/entities/qirat_type.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_event.dart';

class QuranTabView extends StatefulWidget {
  const QuranTabView({super.key});

  @override
  State<QuranTabView> createState() => _QuranTabViewState();
}

class _QuranTabViewState extends State<QuranTabView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<QuranBloc>().add(const CheckQuranAssetStatusEvent());
      }
    });
  }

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
          const QuranTabHeaderWidget(),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 760;
                final padding = EdgeInsets.fromLTRB(
                  20.w,
                  16.h,
                  20.w,
                  16.h + MediaQuery.paddingOf(context).bottom,
                );

                if (isWide) {
                  return GridView.builder(
                    padding: padding,
                    itemCount: QiratType.values.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 122,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                        ),
                    itemBuilder: (context, index) {
                      final qirat = QiratType.values[index];
                      return QuranQiratCardWidget(qirat: qirat);
                    },
                  );
                }

                return ListView.separated(
                  padding: padding,
                  itemCount: QiratType.values.length,
                  separatorBuilder: (_, __) => 12.ver,
                  itemBuilder: (context, index) {
                    final qirat = QiratType.values[index];
                    return QuranQiratCardWidget(qirat: qirat);
                  },
                );
              },
            ),
          ),
          ],
        ),
      ),
    );
  }
}
