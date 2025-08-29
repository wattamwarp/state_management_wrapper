import 'package:get/get.dart';
import 'package:meta/meta.dart';
import '../state_manager.dart';

class GetXStateManager<S> implements StateManager<S> {
  final Rx<S> _rxState;
  late final Stream<S> _broadcastStream;

  GetXStateManager(S initial)
      : _rxState = Rx<S>(initial) {
    _broadcastStream = _rxState.stream.asBroadcastStream();
  }

  @override
  S get state => _rxState.value;

  @override
  Stream<S> get stream => _broadcastStream;

  @override
  void update(S newState) {
    _rxState.value = newState;
    print('[StateManager] State updated: $newState');
  }

  @override
  void modify(S Function(S current) transform) {
    final newState = transform(state);
    update(newState);
    print('[StateManager] State modified: $newState');
  }

  @override
  void dispose() {
    _rxState.close();
  }

  @protected
  Rx<S> get rxState => _rxState;
}
