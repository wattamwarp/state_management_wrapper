import 'state_manager.dart';

/// A decorator that adds logging functionality to any StateManager implementation
class LoggingStateManager<S> implements StateManager<S> {
  final StateManager<S> _delegate;

  LoggingStateManager(this._delegate);

  // Expose the delegate for backend detection
  StateManager<S> get delegate => _delegate;

  @override
  S get state => _delegate.state;

  @override
  Stream<S> get stream => _delegate.stream;

  @override
  void update(S newState) {
    _delegate.update(newState);
    print('[StateManager] State updated: $newState');
  }

  @override
  void modify(S Function(S current) transform) {
    final oldState = _delegate.state;
    _delegate.modify(transform);
    final newState = _delegate.state;
    print('[StateManager] State modified from: $oldState to: $newState');
  }

  @override
  void dispose() {
    print('[StateManager] Disposing state manager with final state: ${_delegate.state}');
    _delegate.dispose();
  }
}
