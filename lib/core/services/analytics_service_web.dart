import 'dart:js_interop';
import 'dart:js_interop_unsafe';

/// Forwards to the global `gtag` function set up in `web/index.html`.
/// The stub in the HTML queues calls made before `gtag.js` finishes
/// loading, so we can fire events during Dart boot without waiting on
/// the network.
void emitAnalyticsEvent(String name, Map<String, Object>? params) {
  final payload = params == null
      ? JSObject()
      : (params.map((k, v) => MapEntry(k, _toJs(v))).jsify() as JSObject);
  _gtag('event'.toJS, name.toJS, payload);
}

JSAny? _toJs(Object v) {
  if (v is String) return v.toJS;
  if (v is num) return v.toJS;
  if (v is bool) return v.toJS;
  return v.toString().toJS;
}

@JS('gtag')
external void _gtag(JSString command, JSString name, [JSObject? params]);

/// Reopens the analytics consent banner defined in `web/index.html`.
void reopenAnalyticsConsent() => _resetAnalyticsConsent();

@JS('resetAnalyticsConsent')
external void _resetAnalyticsConsent();

/// Syncs Light/Dark styling on the external HTML shell and consent pill.
void syncWebTheme(bool isLight) => _syncPortfolioTheme(isLight.toJS);

@JS('syncPortfolioTheme')
external void _syncPortfolioTheme(JSBoolean isLight);

// The existing consent controls live outside Flutter. Measure their actual
// height, including wrapping and device insets, as the window changes.
void Function() watchConsentInset(void Function(double) update) {
  final event = 'portfolio-consent-resize'.toJS;
  void measure() {
    final document = globalContext['document'] as JSObject;
    final banner = document.callMethod<JSObject?>(
        'getElementById'.toJS, 'consent-banner'.toJS);
    update((banner?['offsetHeight'] as JSNumber?)?.toDartDouble ?? 0);
  }

  final listener = ((JSAny? _) => measure()).toJS;
  globalContext.callMethod<JSAny?>('addEventListener'.toJS, event, listener);
  measure();
  return () {
    globalContext.callMethod<JSAny?>(
        'removeEventListener'.toJS, event, listener);
  };
}
