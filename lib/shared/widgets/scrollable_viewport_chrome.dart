part of 'screen_shell.dart';

/// Full-viewport desktop scroller with an outer-edge scrollbar thumb and a
/// subtle top/bottom edge fade that activates only when content overflows so
/// scrolled headings dissolve cleanly behind floating chrome without costing a
/// `saveLayer` on non-scrolling screens.
class _ScrollableViewportChrome extends StatefulWidget {
  const _ScrollableViewportChrome({
    required this.centerVertically,
    required this.child,
  });

  final bool centerVertically;
  final Widget child;

  @override
  State<_ScrollableViewportChrome> createState() =>
      _ScrollableViewportChromeState();
}

class _ScrollableViewportChromeState extends State<_ScrollableViewportChrome> {
  final ScrollController _controller = ScrollController();
  final GlobalKey _scrollerKey = GlobalKey();
  bool _fadeTop = false;
  bool _fadeBottom = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_recomputeFades);
    WidgetsBinding.instance.addPostFrameCallback((_) => _recomputeFades());
  }

  @override
  void dispose() {
    _controller.removeListener(_recomputeFades);
    _controller.dispose();
    super.dispose();
  }

  void _recomputeFades() {
    if (!mounted || !_controller.hasClients) return;
    final pos = _controller.position;
    if (!pos.hasContentDimensions) return;
    final top = pos.pixels > 2;
    final bottom = pos.pixels < pos.maxScrollExtent - 2;
    if (top != _fadeTop || bottom != _fadeBottom) {
      setState(() {
        _fadeTop = top;
        _fadeBottom = bottom;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (_) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _recomputeFades());
        return false;
      },
      child: LayoutBuilder(
        builder: (context, viewport) {
          final scroller = SingleChildScrollView(
            key: _scrollerKey,
            controller: _controller,
            primary: false,
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: viewport.hasBoundedWidth ? viewport.maxWidth : 0.0,
                minHeight: viewport.hasBoundedHeight ? viewport.maxHeight : 0.0,
              ),
              child: Align(
                alignment: widget.centerVertically
                    ? Alignment.center
                    : Alignment.topCenter,
                child: widget.child,
              ),
            ),
          );

          final withScrollbar = RawScrollbar(
            controller: _controller,
            thickness: 5,
            radius: const Radius.circular(AppRadius.sm),
            thumbColor: context.glassBorderStrong,
            mainAxisMargin: AppSpacing.xs,
            crossAxisMargin: AppSpacing.xs,
            fadeDuration: AppMotion.snap,
            timeToFade: AppMotion.ambient,
            child: scroller,
          );

          if (!_fadeTop && !_fadeBottom) {
            return withScrollbar;
          }

          const topFadeStop = 0.02;
          const bottomFadeStop = 0.025;
          return ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (rect) => LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: const [
                Colors.transparent,
                Colors.black,
                Colors.black,
                Colors.transparent,
              ],
              stops: [
                0.0,
                _fadeTop ? topFadeStop : 0.0,
                _fadeBottom ? 1.0 - bottomFadeStop : 1.0,
                1.0,
              ],
            ).createShader(rect),
            child: withScrollbar,
          );
        },
      ),
    );
  }
}
