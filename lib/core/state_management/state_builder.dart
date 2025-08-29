import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'state_manager.dart';
import 'logging_state_manager.dart';
import 'adapters/provider_state_manager.dart';
import 'adapters/cubit_state_manager.dart';
import 'adapters/bloc_state_manager.dart';
import 'adapters/getx_state_manager.dart';
import 'adapters/riverpod_state_manager.dart';

class StateBuilder<S> extends StatelessWidget {
  final StateManager<S> manager;
  final Widget Function(BuildContext context, S state) builder;
  final Widget Function(BuildContext context, Object error)? errorBuilder;
  final Widget Function(BuildContext context)? loadingBuilder;

  const StateBuilder({
    super.key,
    required this.manager,
    required this.builder,
    this.errorBuilder,
    this.loadingBuilder,
  });

  @override
  Widget build(BuildContext context) {
    StateManager<S> actualManager = manager;

    if (manager is LoggingStateManager<S>) {
      actualManager = (manager as LoggingStateManager<S>).delegate;
    }

    actualManager = _unwrapDelegates(actualManager);

    print('StateBuilder: Manager type is ${manager.runtimeType}');
    print('StateBuilder: Actual manager type is ${actualManager.runtimeType}');

    if (actualManager is ProviderStateManager<S>) {
      print('StateBuilder: Using Provider widget');
      return _buildProviderWidget(context, actualManager as ProviderStateManager<S>);
    } else if (actualManager is CubitStateManager<S>) {
      print('StateBuilder: Using Cubit widget');
      return _buildCubitWidget(context, actualManager as CubitStateManager<S>);
    } else if (actualManager is BlocStateManager<S>) {
      print('StateBuilder: Using Bloc widget');
      return _buildBlocWidget(context, actualManager as BlocStateManager<S>);
    } else if (actualManager is GetXStateManager<S>) {
      print('StateBuilder: Using GetX widget');
      return _buildGetXWidget(context, actualManager as GetXStateManager<S>);
    } else if (actualManager is RiverpodStateManager<S>) {
      print('StateBuilder: Using Riverpod widget');
      return _buildRiverpodWidget(context, actualManager as RiverpodStateManager<S>);
    } else {
      print('StateBuilder: Falling back to stream widget for type: ${actualManager.runtimeType}');
      return _buildStreamWidget(context, actualManager);
    }
  }

  StateManager<S> _unwrapDelegates(StateManager<S> manager) {
    StateManager<S> current = manager;

    int maxDepth = 10;
    int depth = 0;

    while (depth < maxDepth) {
      try {
        final dynamic dynamicManager = current;

        if (_hasDelegate(dynamicManager)) {
          final delegate = _getDelegate(dynamicManager);
          if (delegate != null && delegate != current) {
            current = delegate as StateManager<S>;
            depth++;
            continue;
          }
        }

        break;
      } catch (e) {
        break;
      }
    }

    return current;
  }

  bool _hasDelegate(dynamic manager) {
    try {
      final delegate = manager.delegate;
      return delegate != null;
    } catch (e) {
      return false;
    }
  }

  dynamic _getDelegate(dynamic manager) {
    try {
      return manager.delegate;
    } catch (e) {
      return null;
    }
  }

  Widget _buildProviderWidget(BuildContext context, ProviderStateManager<S> providerManager) {
    return ChangeNotifierProvider<ProviderStateManager<S>>.value(
      value: providerManager,
      child: Consumer<ProviderStateManager<S>>(
        builder: (context, manager, child) {
          return builder(context, manager.state);
        },
      ),
    );
  }

  Widget _buildCubitWidget(BuildContext context, CubitStateManager<S> cubitManager) {
    return BlocBuilder<CubitStateManager<S>, S>(
      bloc: cubitManager,
      builder: (context, state) {
        return builder(context, state);
      },
    );
  }

  Widget _buildBlocWidget(BuildContext context, BlocStateManager<S> blocManager) {
    return BlocBuilder<BlocStateManager<S>, S>(
      bloc: blocManager,
      builder: (context, state) {
        return builder(context, state);
      },
    );
  }

  Widget _buildGetXWidget(BuildContext context, GetXStateManager<S> getXManager) {
    return Obx(() {
      return builder(context, getXManager.state);
    });
  }

  Widget _buildRiverpodWidget(BuildContext context, RiverpodStateManager<S> riverpodManager) {
    return _buildStreamWidget(context, riverpodManager);
  }

  Widget _buildStreamWidget(BuildContext context, StateManager<S> stateManager) {
    return StreamBuilder<S>(
      stream: stateManager.stream,
      initialData: stateManager.state,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return errorBuilder?.call(context, snapshot.error!) ??
                 _defaultErrorWidget(context, snapshot.error!);
        }

        if (!snapshot.hasData) {
          return loadingBuilder?.call(context) ??
                 _defaultLoadingWidget(context);
        }

        return builder(context, snapshot.data as S);
      },
    );
  }

  Widget _defaultErrorWidget(BuildContext context, Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, color: Colors.red, size: 48),
          const SizedBox(height: 16),
          Text('Error: $error', style: const TextStyle(color: Colors.red)),
        ],
      ),
    );
  }

  Widget _defaultLoadingWidget(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
