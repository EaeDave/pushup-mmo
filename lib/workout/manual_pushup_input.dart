import 'dart:async';

import 'pushup_input.dart';

class ManualPushUpInput implements PushUpInput {
  final _controller = StreamController<PushUpEvent>.broadcast();
  bool _isRunning = false;

  @override
  Stream<PushUpEvent> get events => _controller.stream;

  @override
  Future<void> start() async {
    _isRunning = true;
  }

  @override
  Future<void> stop() async {
    _isRunning = false;
  }

  void recordPushUp({DateTime? timestamp}) {
    if (!_isRunning) {
      return;
    }
    _controller.add(
      PushUpEvent(
        timestamp: timestamp ?? DateTime.now(),
        source: PushUpInputSource.manual,
      ),
    );
  }

  Future<void> dispose() async {
    await _controller.close();
  }
}
