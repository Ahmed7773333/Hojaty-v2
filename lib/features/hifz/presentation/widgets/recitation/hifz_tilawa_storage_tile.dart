import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_model_status.dart';
import 'package:hojaty/features/hifz/engine/tilawa_engine.dart';
import 'package:material_ui/material_ui.dart';

class HifzTilawaStorageTile extends StatefulWidget {
  const HifzTilawaStorageTile({super.key});

  @override
  State<HifzTilawaStorageTile> createState() => _HifzTilawaStorageTileState();
}

class _HifzTilawaStorageTileState extends State<HifzTilawaStorageTile> {
  TilawaModelStatus? _status;
  bool _isClearing = false;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    final status = await injector<TilawaEngine>().checkModelStatus();
    if (!mounted) return;
    setState(() => _status = status);
  }

  Future<void> _deleteCache() async {
    setState(() => _isClearing = true);
    await injector<TilawaEngine>().clearModelCache();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.strings.hifzSmartReciteModelDeleted)),
    );
    await _loadStatus();
    if (!mounted) return;
    setState(() => _isClearing = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final status = _status;
    if (status == null || !status.isAvailable) {
      return const SizedBox.shrink();
    }

    final sizeLabel = status.isDownloaded
        ? context.strings.hifzSmartReciteOfflineModelSize(
            status.cachedMegabytes.toStringAsFixed(1),
          )
        : context.strings.hifzSmartReciteModelNotDownloaded;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCardUnselected
            : AppColors.lightCardSelected,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColors.accentGold.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.record_voice_over_rounded,
            color: AppColors.accentGold,
            size: 22.r,
          ),
          10.hor,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.strings.hifzSmartReciteOfflineModelTitle,
                  style: context.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                  ),
                ),
                Text(
                  sizeLabel,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (status.isDownloaded)
            TextButton(
              onPressed: _isClearing ? null : _deleteCache,
              child: _isClearing
                  ? SizedBox(
                      width: 16.r,
                      height: 16.r,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      context.strings.hifzSmartReciteDeleteModel,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: Theme.of(context).colorScheme.error,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
        ],
      ),
    );
  }
}

