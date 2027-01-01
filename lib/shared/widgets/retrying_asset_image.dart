import 'dart:async';

import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

/// `Image.asset` that survives a transient fetch failure.
///
/// On the web, assets are HTTP fetches; a dropped request left the plain
/// `Image.asset` blank for the rest of the session (no service worker, and
/// Flutter never retries a failed image load). This evicts the failed entry
/// and retries with a short backoff, then gives up quietly so the
/// surrounding placeholder/gradient still reads as intentional.
class RetryingAssetImage extends StatefulWidget {
  const RetryingAssetImage(
    this.path, {
    super.key,
    this.fit,
    this.alignment = Alignment.center,
    this.cacheWidth,
    this.cacheHeight,
    this.filterQuality = FilterQuality.medium,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.gaplessPlayback = false,
    this.fadeIn = true,
    this.maxRetries = 2,
  });

  final String path;
  final BoxFit? fit;
  final Alignment alignment;
  final int? cacheWidth;
  final int? cacheHeight;
  final FilterQuality filterQuality;
  final String? semanticLabel;

  /// Marks the image purely decorative — no semantics node at all. Use when
  /// a labelled container already names the thing the image depicts, so a
  /// screen reader doesn't also stop on an unlabelled "image".
  final bool excludeFromSemantics;
  final bool gaplessPlayback;
  final bool fadeIn;
  final int maxRetries;

  @override
  State<RetryingAssetImage> createState() => _RetryingAssetImageState();
}

class _RetryingAssetImageState extends State<RetryingAssetImage> {
  int _attempt = 0;
  Timer? _retryTimer;

  @override
  void dispose() {
    _retryTimer?.cancel();
    super.dispose();
  }

  void _scheduleRetry() {
    if (_retryTimer != null || _attempt >= widget.maxRetries) return;
    _retryTimer = Timer(Duration(milliseconds: 800 * (_attempt + 1)), () {
      _retryTimer = null;
      if (!mounted) return;
      final provider = AssetImage(widget.path);
      provider.evict();
      ResizeImage.resizeIfNeeded(
        widget.cacheWidth,
        widget.cacheHeight,
        provider,
      ).evict();
      setState(() => _attempt++);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMedia.reduceMotion(context);
    return RepaintBoundary(
      child: Image.asset(
        widget.path,
        key: ValueKey(_attempt),
        fit: widget.fit,
        alignment: widget.alignment,
        cacheWidth: widget.cacheWidth,
        cacheHeight: widget.cacheHeight,
        filterQuality: widget.filterQuality,
        semanticLabel: widget.semanticLabel,
        excludeFromSemantics: widget.excludeFromSemantics,
        gaplessPlayback: widget.gaplessPlayback,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (!widget.fadeIn || wasSynchronouslyLoaded || reduceMotion) {
            return child;
          }
          return AnimatedOpacity(
            opacity: frame == null ? 0.0 : 1.0,
            duration: AppMotion.chipHover,
            curve: AppMotion.easeOutSnappy,
            child: child,
          );
        },
        errorBuilder: (context, error, stackTrace) {
          _scheduleRetry();
          return const SizedBox.expand();
        },
      ),
    );
  }
}
