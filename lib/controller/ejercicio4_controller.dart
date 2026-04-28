import '../model/ejercicio4_model.dart';

class Ejercicio4Controller {
  String calcular(List<String> inputs) {
    if (inputs.length != 10) {
      return 'Se requieren exactamente 10 valores.';
    }

    final List<int> valores = [];
    for (var i = 0; i < inputs.length; i++) {
      final texto = inputs[i].trim();
      if (texto.isEmpty) {
        return 'Ingrese el valor ${i + 1}.';
      }

      final valor = int.tryParse(texto);
      if (valor == null) {
        return 'El valor ${i + 1} debe ser un numero entero.';
      }

      valores.add(valor);
    }

    final resultado = Ejercicio4Model.calcular(valores);
    final promedio = resultado['promedio'] as num;
    return 'Suma: ${resultado['suma']}\n'
      'Suma de cuadrados: ${resultado['sumaCuadrados']}\n'
      'Promedio: ${promedio.toStringAsFixed(2)}\n'
      'Maximo: ${resultado['maximo']}\n'
      'Minimo: ${resultado['minimo']}';
  }
}