import 'dart:async';
import 'package:flutter/foundation.dart';
import '../state_manager.dart';

class ProviderStateManager<S> extends ChangeNotifier implements StateManager<S> {
  ProviderStateManager(S initial) : _state = initial;

  S _state;
  final _controller = StreamController<S>.broadcast();

  @override
  S get state => _state;

  @override
  Stream<S> get stream => _controller.stream;

  @override
  void update(S newState) {
    if (_controller.isClosed) return;
    _state = newState;
    _controller.add(_state);
      notifyListeners();
  }

  @override
  void modify(S Function(S current) transform) => update(transform(state));

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }
}
