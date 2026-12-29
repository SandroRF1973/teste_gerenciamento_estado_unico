import 'package:flutter/widgets.dart';
import 'package:teste_gerenciamento_estado_unico/contracts/observable.dart';

class ObservableBuilder extends ListenableBuilder {
  const ObservableBuilder({super.key, required Observable observable, required super.builder, super.child}) : super(listenable: observable);
}
