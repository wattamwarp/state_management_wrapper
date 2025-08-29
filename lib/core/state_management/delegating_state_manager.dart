import 'state_manager.dart';
import 'state_manager_factory.dart';

/// Base class for feature-specific state managers that automatically handles delegation
abstract class DelegatingStateManager<S> implements StateManager<S> {
  final StateManager<S> _delegate;

  DelegatingStateManager({
    required StateBackendType backend,
    required S initial,
  }) : _delegate = StateManagerFactory.create<S>(backend, initial);

  // Automatically expose the delegate for backend detection
  StateManager<S> get delegate => _delegate;

  // Delegate all StateManager methods to the backend
  @override
  S get state => _delegate.state;

  @override
  Stream<S> get stream => _delegate.stream;

  @override
  void update(S newState) => _delegate.update(newState);

  @override
  void modify(S Function(S current) transform) => _delegate.modify(transform);

  @override
  void dispose() => _delegate.dispose();
}
