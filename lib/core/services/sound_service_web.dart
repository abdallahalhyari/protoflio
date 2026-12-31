import 'dart:js_interop';
import 'dart:js_interop_unsafe';

@JS('window')
external JSObject get _window;

JSObject? _audioCtx;

JSObject? _getAudioContext() {
  if (_audioCtx != null) return _audioCtx;
  try {
    if (_window.has('AudioContext')) {
      final constructor =
          _window.getProperty('AudioContext'.toJS) as JSFunction;
      _audioCtx = constructor.callAsConstructor();
    } else if (_window.has('webkitAudioContext')) {
      final constructor =
          _window.getProperty('webkitAudioContext'.toJS) as JSFunction;
      _audioCtx = constructor.callAsConstructor();
    }
  } catch (_) {}
  return _audioCtx;
}

void playWebClick() => _playTone(
      startFreq: 1200,
      endFreq: 400,
      rampSec: 0.015,
      volume: 0.08,
      stopSec: 0.02,
    );

void playWebPageTurn() => _playTone(
      startFreq: 350,
      endFreq: 180,
      rampSec: 0.06,
      volume: 0.07,
      stopSec: 0.07,
    );

void _playTone({
  required double startFreq,
  required double endFreq,
  required double rampSec,
  required double volume,
  required double stopSec,
}) {
  try {
    final ctx = _getAudioContext();
    if (ctx == null) return;

    final state = (ctx.getProperty('state'.toJS) as JSString).toDart;
    if (state == 'suspended') {
      ctx.callMethod('resume'.toJS);
    }

    final osc = ctx.callMethod('createOscillator'.toJS) as JSObject;
    final gain = ctx.callMethod('createGain'.toJS) as JSObject;
    final dest = ctx.getProperty('destination'.toJS) as JSObject;
    final currentTime =
        (ctx.getProperty('currentTime'.toJS) as JSNumber).toDartDouble;

    final freq = osc.getProperty('frequency'.toJS) as JSObject;
    freq.callMethod('setValueAtTime'.toJS, startFreq.toJS, currentTime.toJS);
    freq.callMethod('exponentialRampToValueAtTime'.toJS, endFreq.toJS,
        (currentTime + rampSec).toJS);

    final gainNode = gain.getProperty('gain'.toJS) as JSObject;
    gainNode.callMethod('setValueAtTime'.toJS, volume.toJS, currentTime.toJS);
    gainNode.callMethod('exponentialRampToValueAtTime'.toJS, 0.0001.toJS,
        (currentTime + rampSec).toJS);

    osc.callMethod('connect'.toJS, gain);
    gain.callMethod('connect'.toJS, dest);

    osc.callMethod('start'.toJS, currentTime.toJS);
    osc.callMethod('stop'.toJS, (currentTime + stopSec).toJS);
  } catch (_) {}
}
