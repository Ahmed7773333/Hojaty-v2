import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:material_ui/material_ui.dart';

class ZakatFormSectionCard extends StatelessWidget {
  const ZakatFormSectionCard({
    super.key,
    required this.children,
    this.title,
    this.icon,
  });

  final String? title;
  final IconData? icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Card(
      margin: EdgeInsetsDirectional.zero,
      child: Padding(
        padding: EdgeInsetsDirectional.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Row(
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: 18.r,
                      color: isDark
                          ? AppColors.accentGoldLight
                          : context.colors.primary,
                    ),
                    8.hor,
                  ],
                  Expanded(
                    child: Text(
                      title!,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15.sp,
                        color: context.colors.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
              12.ver,
            ],
            ...children,
          ],
        ),
      ),
    );
  }
}
