import 'pushup_input.dart';

class PosePushUpInputStub implements PushUpInput {
  const PosePushUpInputStub();

  @override
  Stream<PushUpEvent> get events => const Stream<PushUpEvent>.empty();

  @override
  Future<void> start() async {
    throw UnsupportedError('Input por câmera está fora do escopo do MVP.');
  }

  @override
  Future<void> stop() async {}
}
