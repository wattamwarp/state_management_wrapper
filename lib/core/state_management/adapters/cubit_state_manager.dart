import 'package:bloc/bloc.dart';
import '../state_manager.dart';

class CubitStateManager<S> extends Cubit<S> implements StateManager<S> {
  CubitStateManager(S initial) : super(initial);

  @override
  S get state => super.state;

  @override
  Stream<S> get stream => super.stream;

  @override
  void update(S newState) => emit(newState);

  @override
  void modify(S Function(S current) transform) => update(transform(state));

  @override
  void dispose() => close();
}
