{{flutter_js}}
{{flutter_build_config}}

// Only warm the standard Skwasm build on browsers that can use it.
// Flutter still selects and starts the renderer, including JS fallbacks.
if (_flutter.supportsDart2Wasm && navigator.vendor === 'Google Inc.' &&
    window.ImageDecoder && Intl.Segmenter && Intl.v8BreakIterator &&
    _flutter.buildConfig.builds.some(build => build.renderer === 'skwasm')) {
  const hints = document.getElementById('skwasm-hints');
  if (hints) document.head.appendChild(hints.content);
}

_flutter.loader.load({
  config: { canvasKitBaseUrl: '/canvaskit/' },
  serviceWorkerSettings: null
});
