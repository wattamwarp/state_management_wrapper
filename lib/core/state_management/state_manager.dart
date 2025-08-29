import 'dart:async';
import 'dart:developer';

abstract class StateManager<S> {
  S get state;

  Stream<S> get stream;

  void update(S newState);

  void modify(S Function(S current) transform) {
    final newState = transform(state);
    update(newState);
  }

  void dispose();
}

class GlobalStateRegistry {
  GlobalStateRegistry._();

  static final Map<Type, StateManager<dynamic>> _registry = {};

  static void register<S>(StateManager<S> manager, {bool override = false}) {
    final exists = _registry.containsKey(S);
    if (exists && !override) {
      throw StateError(
        'StateManager<$S> already registered. Set override=true to replace.',
      );
    }
    _registry[S] = manager;
  }

  static StateManager<S> of<S>() {
    final manager = _registry[S];
    if (manager == null) {
      throw StateError('No StateManager<$S> registered.');
    }
    return manager as StateManager<S>;
  }

  static bool isRegistered<S>() => _registry.containsKey(S);

  static void disposeAll() {
    for (final m in _registry.values) {
      m.dispose();
    }
    _registry.clear();
  }
}
