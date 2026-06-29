class PushUpEvent {
  const PushUpEvent({required this.timestamp, required this.source});

  final DateTime timestamp;
  final PushUpInputSource source;
}

enum PushUpInputSource { manual, camera }

abstract interface class PushUpInput {
  Stream<PushUpEvent> get events;

  Future<void> start();

  Future<void> stop();
}
