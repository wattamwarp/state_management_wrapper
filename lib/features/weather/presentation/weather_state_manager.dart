import '../../../core/state_management/state_manager.dart';
import '../../../core/state_management/state_manager_factory.dart';
import '../../weather/data/weather_repository.dart';
import 'weather_state.dart';

class WeatherStateManager extends StateManager<WeatherState> {
  final StateManager<WeatherState> _delegate;
  final WeatherRepository _repository;

  WeatherStateManager({
    required StateBackendType backend,
    WeatherRepository? repository,
  })  : _delegate = StateManagerFactory.create<WeatherState>(backend, const WeatherInitial()),
        _repository = repository ?? WeatherRepository();

  @override
  WeatherState get state => _delegate.state;

  @override
  Stream<WeatherState> get stream => _delegate.stream;

  @override
  void update(WeatherState newState) => _delegate.update(newState);

  @override
  void modify(WeatherState Function(WeatherState current) transform) => _delegate.modify(transform);

  @override
  void dispose() => _delegate.dispose();

  Future<void> loadWeather() async {
    update(const WeatherLoading());
    try {
      final weather = await _repository.fetchWeather();
      update(WeatherLoaded(weather));
    } catch (e) {
      update(WeatherError(e.toString()));
    }
  }
}
