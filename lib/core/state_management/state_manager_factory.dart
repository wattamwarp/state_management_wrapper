import 'package:state_management_wrapper/core/state_management/adapters/getx_state_manager.dart';
import 'adapters/bloc_state_manager.dart';
import 'adapters/cubit_state_manager.dart';
import 'adapters/provider_state_manager.dart';
import 'adapters/riverpod_state_manager.dart';
import 'logging_state_manager.dart';
import 'state_manager.dart';

enum StateBackendType { cubit, bloc, provider, riverpod, getX }

class StateManagerFactory {
  static StateManager<S> create<S>(StateBackendType backend, S initial) {
    StateManager<S> manager;

    switch (backend) {
      case StateBackendType.cubit:
        manager = CubitStateManager<S>(initial);
        break;
      case StateBackendType.bloc:
        manager = BlocStateManager<S>(initial);
        break;
      case StateBackendType.provider:
        manager = ProviderStateManager<S>(initial);
        break;
      case StateBackendType.riverpod:
        manager = RiverpodStateManager<S>(initial);
        break;
      case StateBackendType.getX:
        manager = GetXStateManager<S>(initial);
        break;
    }

    // Optionally wrap with logging - can be controlled by a flag
    return LoggingStateManager<S>(manager);
  }
}
