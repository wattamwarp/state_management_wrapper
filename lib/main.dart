import 'package:flutter/material.dart';
import 'package:state_management_wrapper/features/stock_market/presentation/stock_screen.dart';
import 'core/state_management/state_manager.dart';
import 'core/state_management/state_manager_factory.dart';
import 'core/state_management/state_builder.dart';

import 'features/weather/presentation/weather_state_manager.dart';

void main() {
  if (!GlobalStateRegistry.isRegistered<int>()) {
    final counterManager = StateManagerFactory.create<int>(StateBackendType.cubit, 0);
    GlobalStateRegistry.register<int>(counterManager, override: true);
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // Lazy registration safeguard for test environments.
    if (!GlobalStateRegistry.isRegistered<int>()) {
      final counterManager = StateManagerFactory.create<int>(StateBackendType.cubit, 0);
      GlobalStateRegistry.register<int>(counterManager, override: true);
    }
    // Use WeatherStateManager with any backend (e.g., cubit, bloc, provider, riverpod)
    final weatherManager = WeatherStateManager(backend: StateBackendType.cubit);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: StockScreen(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  StateManager<int> get _counterManager => GlobalStateRegistry.of<int>();

  void _incrementCounter() => _counterManager.modify((c) => c + 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            StateBuilder<int>(
              manager: _counterManager,
              builder: (context, value) => Text(
                '$value',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
