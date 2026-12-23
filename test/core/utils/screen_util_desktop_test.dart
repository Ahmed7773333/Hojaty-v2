import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';

void main() {
  testWidgets('ScreenUtil keeps mobile scale unchanged on 375x812', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(375, 812)),
        child: Builder(
          builder: (context) {
            ScreenUtil.init(context: context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(ScreenUtil.screenWidth, 375.0);
    expect(ScreenUtil.scaleWidth, closeTo(1.0, 0.001));
    expect(ScreenUtil.scaleHeight, closeTo(1.0, 0.001));
    expect(ScreenUtil.isCompact, isTrue);
    expect(ScreenUtil.isDesktopLayout, isFalse);
  });

  testWidgets('ScreenUtil clamps wide macOS window 1440x900 without stretching', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(1440, 900)),
        child: Builder(
          builder: (context) {
            ScreenUtil.init(context: context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(ScreenUtil.screenWidth, 1440.0);
    expect(1.sw, 1440.0);
    expect(ScreenUtil.scaleWidth, lessThanOrEqualTo(1.18));
    expect(ScreenUtil.scaleHeight, lessThanOrEqualTo(1.18));
    expect(ScreenUtil.scaleText, lessThanOrEqualTo(1.18));
    expect(ScreenUtil.isExpanded, isTrue);
    expect(ScreenUtil.isDesktopLayout, isTrue);
  });
}
