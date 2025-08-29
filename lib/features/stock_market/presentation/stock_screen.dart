import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/state_management/state_builder.dart';
import '../../../core/state_management/state_manager_factory.dart';
import '../domain/stock.dart';
import 'stock_state_manager.dart';

class StockScreen extends StatelessWidget {
  final StockStateManager stockManager = StockStateManager(
    backend: StateBackendType.cubit,
    initial: Stock(symbol: 'AAPL', price: 150.0, change: 0.0, volume: 10000),
  );

  StockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stock Market')),
      body: Center(
        child: StateBuilder<Stock>(
          manager: stockManager,
          builder: (context, stock) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Symbol: ${stock.symbol}', style: const TextStyle(fontSize: 24)),
                Text('Price: \$${stock.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 24)),
                Text('Change: \$${stock.change.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, color: stock.change >= 0 ? Colors.green : Colors.red)),
                Text('Volume: ${stock.volume}', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    // Simulate a random price update
                    final random = Random();
                    final newPrice = stock.price + (random.nextDouble() * 10 - 5);
                    stockManager.updatePrice(newPrice);
                  },
                  child: const Text('Update Price'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

