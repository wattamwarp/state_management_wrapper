import 'package:bloc/bloc.dart';
import '../state_manager.dart';

class _EmitEvent<S> {
  final S value;
  const _EmitEvent(this.value);
}

class _ModifyEvent<S> {
  final S Function(S current) transform;
  const _ModifyEvent(this.transform);
}

class BlocStateManager<S> extends Bloc<Object, S> implements StateManager<S> {
  BlocStateManager(S initial) : super(initial) {
    on<_EmitEvent<S>>((event, emit) => emit(event.value));
    on<_ModifyEvent<S>>((event, emit) => emit(event.transform(state)));
  }

  @override
  S get state => super.state;

  @override
  Stream<S> get stream => super.stream;

  @override
  void update(S newState) => add(_EmitEvent<S>(newState));

  @override
  void modify(S Function(S current) transform) => add(_ModifyEvent<S>(transform));

  @override
  void dispose() => close();
}
