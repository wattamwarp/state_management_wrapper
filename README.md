# state_management_wrapper

A new Flutter project.

## Overview

This project provides a custom, type-safe state management solution for Flutter, centered around the `StateManager` abstraction and a global registry for managing state across your application.

### Core Components

#### 1. `StateManager<S>` (Abstract Class)
- **Purpose:** Contract for managing state of type `S`.
- **Key Members:**
  - `S get state;` — Current state.
  - `Stream<S> get stream;` — Stream of state changes.
  - `void update(S newState);` — Update state.
  - `void modify(S Function(S current) transform);` — Update state via transformation.
  - `void dispose();` — Clean up resources.

#### 2. `GlobalStateRegistry` (Singleton)
- **Purpose:** Central registry for all `StateManager` instances, allowing global access and lifecycle management.
- **Key Members:**
  - `register<S>(StateManager<S> manager, {bool override = false})` — Register a manager for type `S`.
  - `of<S>()` — Retrieve the registered manager for type `S`.
  - `isRegistered<S>()` — Check if a manager for `S` is registered.
  - `disposeAll()` — Dispose all managers and clear the registry.

#### 3. `StateBuilder<S>` (Widget)
- **Purpose:** Connects your UI to a `StateManager<S>`, making your UI reactive with minimal boilerplate. Supports adapters for Provider, Bloc, GetX, Riverpod, or a simple stream.
- **Key Features:**
  - Accepts a `StateManager` and a builder function.
  - Handles error and loading states with optional custom builders.
  - Adapts to the type of state manager used.

## Usage Example

```dart
final counterManager = CounterStateManager();
GlobalStateRegistry.register<CounterState>(counterManager);

final manager = GlobalStateRegistry.of<CounterState>();
manager.update(CounterState(value: 1));
```

### Using StateBuilder Widget

```dart
import 'package:state_management_wrapper/core/state_management/state_builder.dart';
import 'package:state_management_wrapper/core/state_management/state_manager.dart';

class CounterState {
  final int value;
  CounterState({required this.value});
}

class CounterManager extends StateManager<CounterState> {
  // ...implement required members...
}

StateBuilder<CounterState>(
  manager: GlobalStateRegistry.of<CounterState>(),
  builder: (context, state) {
    return Text('Counter: \\${state.value}');
  },
  errorBuilder: (context, error) => Text('Error: \\${error}'),
  loadingBuilder: (context) => CircularProgressIndicator(),
)
```

- `manager`: The StateManager instance to listen to.
- `builder`: Called with the latest state to build your UI.
- `errorBuilder` (optional): Custom error UI.
- `loadingBuilder` (optional): Custom loading UI.

## Benefits
- **Simple and Lightweight:** Minimal boilerplate, easy to understand.
- **Type-Safe:** State managers are registered and retrieved by type.
- **Centralized Management:** All state managers are accessible via a single registry.
- **Reactive UI:** StateBuilder keeps your UI in sync with state changes.
- **Extensible:** Supports adapters for popular state management libraries and custom implementations.

## Communication Flow

1. **StateManager** holds the current state and exposes a stream of state changes.
2. **GlobalStateRegistry** registers and retrieves StateManager instances by type.
3. **StateBuilder** subscribes to the StateManager's stream and rebuilds the UI on state changes.
4. Calling `update` or `modify` on the StateManager emits a new state.
5. StateBuilder receives the new state and updates the UI.

This ensures a clear separation of concerns: StateManager handles business logic and state, StateBuilder handles UI updates.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
