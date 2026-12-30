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
  });
}
