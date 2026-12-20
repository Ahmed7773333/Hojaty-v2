import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/homelayout/data/models/athkar_category_model.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/athkar/athkar_all_categories_list_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/athkar/athkar_empty_search_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/athkar/athkar_section_header_widget.dart';

class AthkarSearchResultsWidget extends StatelessWidget {
  final List<AthkarCategoryModel> results;
  final ValueChanged<AthkarCategoryModel> onCategoryTap;
  final VoidCallback onClear;

  const AthkarSearchResultsWidget({
    super.key,
    required this.results,
    required this.onCategoryTap,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return AthkarEmptySearchWidget(onClear: onClear);
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
          sliver: SliverToBoxAdapter(
            child: AthkarSectionHeaderWidget(
              title: context.strings.searchResults,
              badgeText: '${results.length}',
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            16.w,
            0,
            16.w,
            12.h + MediaQuery.paddingOf(context).bottom,
          ),
          sliver: AthkarAllCategoriesListWidget(
            categories: results,
            onCategoryTap: onCategoryTap,
          ),
        ),
      ],
    );
  }
}
