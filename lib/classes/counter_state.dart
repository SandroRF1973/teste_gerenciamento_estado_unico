import 'package:teste_gerenciamento_estado_unico/controllers/change_state.dart';

class CounterState extends ChangeState {
  int _counter = 0;
  int get counter => _counter;

  void increment() {
    _counter++;
    notifyCallback();
  }
}
