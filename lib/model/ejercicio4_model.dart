class Ejercicio4Model {
  static Map<String, num> calcular(List<int> valores) {
    int suma = 0;
    int sumaCuadrados = 0;
    int maximo = valores.first;
    int minimo = valores.first;

    for (final valor in valores) {
      suma += valor;
      sumaCuadrados += valor * valor;
      if (valor > maximo) {
        maximo = valor;
      }
      if (valor < minimo) {
        minimo = valor;
      }
    }

    final promedio = suma / valores.length;

    return {
      'suma': suma,
      'sumaCuadrados': sumaCuadrados,
      'promedio': promedio,
      'maximo': maximo,
      'minimo': minimo,
    };
  }
}