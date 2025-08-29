import 'dart:developer';

import '../../../core/state_management/delegating_state_manager.dart';
import '../../../core/state_management/state_manager_factory.dart';
import '../domain/stock.dart';

class StockStateManager extends DelegatingStateManager<Stock> {
  StockStateManager({
    required StateBackendType backend,
    required Stock initial,
  }) : super(backend: backend, initial: initial);

  // Only business logic methods need to be defined
  void updatePrice(double newPrice) {
    modify((current) => current.copyWith(
      price: newPrice,
      change: newPrice - current.price,
      volume: current.volume + 100, // Simulate volume change
    ));
  }
}
