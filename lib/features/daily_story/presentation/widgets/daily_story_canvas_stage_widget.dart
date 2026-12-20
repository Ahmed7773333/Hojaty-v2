import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/daily_story/presentation/bloc/daily_story_bloc.dart';
import 'package:hojaty/features/daily_story/presentation/bloc/daily_story_event.dart';
import 'package:hojaty/features/daily_story/presentation/bloc/daily_story_state.dart';
import 'package:hojaty/features/daily_story/presentation/widgets/daily_story_canvas_widget.dart';

/// Hosts the 9:16 card. Only the [RepaintBoundary] is exported, so the
/// rounded corners and shadow stay preview-only and the shared image is
/// full-bleed.
class DailyStoryCanvasStageWidget extends StatefulWidget {
  final GlobalKey canvasKey;

  const DailyStoryCanvasStageWidget({super.key, required this.canvasKey});

  @override
  State<DailyStoryCanvasStageWidget> createState() =>
      _DailyStoryCanvasStageWidgetState();
}

class _DailyStoryCanvasStageWidgetState
    extends State<DailyStoryCanvasStageWidget> {
  static const double _swipeDistanceThreshold = 60;
  static const double _swipeVelocityThreshold = 300;
  static const double _maxDragOffset = 120;
  static const Duration _snapBackDuration = Duration(milliseconds: 220);

  double _dragOffset = 0;
  bool _isDragging = false;

  void _onDragUpdate(DragUpdateDetails details) {
    setState(() {
      _isDragging = true;
      _dragOffset =
          (_dragOffset + details.delta.dx).clamp(-_maxDragOffset, _maxDragOffset);
    });
  }

  void _onDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    final shouldChangeStory = _dragOffset.abs() >= _swipeDistanceThreshold ||
        velocity.abs() >= _swipeVelocityThreshold;

    setState(() {
      _isDragging = false;
      _dragOffset = 0;
    });

    if (shouldChangeStory) {
      context.read<DailyStoryBloc>().add(const ShuffleDailyStoryEvent());
    }
  }

  void _onDragCancel() {
    setState(() {
      _isDragging = false;
      _dragOffset = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(20.r);

    return BlocBuilder<DailyStoryBloc, DailyStoryState>(
      buildWhen: (prev, curr) =>
          prev.currentStory != curr.currentStory ||
          prev.selectedPalette != curr.selectedPalette ||
          prev.isSharing != curr.isSharing,
      builder: (context, state) {
        final story = state.currentStory;
        if (story == null) return const SizedBox.shrink();

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragUpdate: state.isSharing ? null : _onDragUpdate,
          onHorizontalDragEnd: state.isSharing ? null : _onDragEnd,
          onHorizontalDragCancel: state.isSharing ? null : _onDragCancel,
          child: AnimatedContainer(
            duration: _isDragging ? Duration.zero : _snapBackDuration,
            curve: Curves.easeOutCubic,
            transform: Matrix4.translationValues(_dragOffset, 0, 0),
            child: Center(
              child: AspectRatio(
                aspectRatio: 9 / 16,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: borderRadius,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: 0.25),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: borderRadius,
                    child: RepaintBoundary(
                      key: widget.canvasKey,
                      child: AnimatedSwitcher(
                        duration: DailyStoryCanvasWidget.transitionDuration,
                        layoutBuilder: (current, previous) => Stack(
                          fit: StackFit.expand,
                          children: [...previous, ?current],
                        ),
                        child: DailyStoryCanvasWidget(
                          key: ValueKey(
                            '${story.id}_${state.selectedPalette.name}',
                          ),
                          story: story,
                          palette: state.selectedPalette,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

