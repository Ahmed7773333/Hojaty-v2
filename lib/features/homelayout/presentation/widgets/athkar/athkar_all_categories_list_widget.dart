import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/homelayout/data/models/athkar_category_model.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/athkar/athkar_category_tile_widget.dart';

class AthkarAllCategoriesListWidget extends StatelessWidget {
  final List<AthkarCategoryModel> categories;
  final ValueChanged<AthkarCategoryModel> onCategoryTap;

  const AthkarAllCategoriesListWidget({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.crossAxisExtent >= 700;
        if (!isWide) {
          return SliverList.separated(
            itemCount: categories.length,
            separatorBuilder: (_, __) => 10.ver,
            itemBuilder: (context, index) {
              final category = categories[index];
              return AthkarCategoryTileWidget(
                category: category,
                index: index + 1,
                onTap: () => onCategoryTap(category),
              );
            },
          );
        }

        return SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 76,
            crossAxisSpacing: 12,
            mainAxisSpacing: 10,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final category = categories[index];
              return AthkarCategoryTileWidget(
                category: category,
                index: index + 1,
                onTap: () => onCategoryTap(category),
              );
            },
            childCount: categories.length,
          ),
        );
      },
    );
  }
}
