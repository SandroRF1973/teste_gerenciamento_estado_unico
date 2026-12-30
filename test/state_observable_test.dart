import 'package:flutter_test/flutter_test.dart';
import 'package:teste_gerenciamento_estado_unico/controllers/state_observable.dart';

void main() {
  group('Should test StateObservable', () {
    test('Should update state correctly when we increment counter', () {
      // Arrange
      final counterState = StateObservable(0);

      // Act
      counterState.state++;

      // Assert
      expect(counterState.state, 1);
    });

    test('Should execute StateObservable callback when we incrementCounter', () {
      // Arrange
      bool isCallbackExecuted = false;
      final counterState = StateObservable(0);

      // Act
      void callback() {
        isCallbackExecuted = true;
      }

      counterState.addListener(callback);

      counterState.state++;

      // Assert
      expect(counterState.state, 1);

      expect(isCallbackExecuted, true);
    });
  });
}

abstract class BaseState {}

class InitialState extends BaseState {}

class LoadingState extends BaseState {}

class SuccessState extends BaseState {}

class ErrorState extends BaseState {}
