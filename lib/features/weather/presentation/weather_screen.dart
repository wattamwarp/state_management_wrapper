import 'package:flutter/material.dart';
import '../../../core/state_management/state_builder.dart';
import 'weather_state_manager.dart';
import 'weather_state.dart';

class WeatherScreen extends StatelessWidget {
  final WeatherStateManager manager;
  const WeatherScreen({super.key, required this.manager});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather')),
      body: Center(
        child: StateBuilder<WeatherState>(
          manager: manager,
          builder: (context, state) {
            if (state is WeatherInitial) {
              return ElevatedButton(
                onPressed: manager.loadWeather,
                child: const Text('Load Weather'),
              );
            } else if (state is WeatherLoading) {
              return const CircularProgressIndicator();
            } else if (state is WeatherLoaded) {
              final weather = state.weather;
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(weather.icon, style: const TextStyle(fontSize: 64)),
                  Text(weather.city, style: Theme.of(context).textTheme.headlineSmall),
                  Text('${weather.temperature}°C', style: Theme.of(context).textTheme.headlineMedium),
                  Text(weather.description, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: manager.loadWeather,
                    child: const Text('Reload'),
                  ),
                ],
              );
            } else if (state is WeatherError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}', style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: manager.loadWeather,
                    child: const Text('Retry'),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
