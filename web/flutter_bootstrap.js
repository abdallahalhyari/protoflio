{{flutter_js}}
{{flutter_build_config}}

// Only warm the standard Skwasm build on browsers that can actually run it
// (including WebGL support required by Flutter's own Skwasm eligibility gate).
// Flutter still selects and starts the renderer, including JS fallbacks.
const hasWebGL = (() => {
  try {
    const canvas = document.createElement('canvas');
    canvas.width = 1;
    canvas.height = 1;
    return !!(canvas.getContext('webgl2') || canvas.getContext('webgl'));
  } catch (_) {
    return false;
  }
})();
if (hasWebGL && _flutter.supportsDart2Wasm &&
    navigator.vendor === 'Google Inc.' &&
    window.ImageDecoder && Intl.Segmenter && Intl.v8BreakIterator &&
    _flutter.buildConfig.builds.some(build => build.renderer === 'skwasm')) {
  const hints = document.getElementById('skwasm-hints');
  if (hints) document.head.appendChild(hints.content);
}

_flutter.loader.load({
  config: { canvasKitBaseUrl: '/canvaskit/' },
  serviceWorkerSettings: null
});
