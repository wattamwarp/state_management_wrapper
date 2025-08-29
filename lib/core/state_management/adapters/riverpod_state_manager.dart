import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state_manager.dart';

class RiverpodStateManager<S> extends StateNotifier<S> implements StateManager<S> {
  RiverpodStateManager(S initial) : super(initial);

  final _controller = StreamController<S>.broadcast();

  @override
  S get state => super.state;

  @override
  Stream<S> get stream => _controller.stream;

  @override
  void update(S newState) {
    if (_controller.isClosed) return;
    state = newState;
    _controller.add(state);
  }

  @override
  void modify(S Function(S current) transform) => update(transform(state));

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }
}
