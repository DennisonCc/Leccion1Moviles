import 'package:flutter/material.dart';
import '../controller/ejercicio4_controller.dart';

//Atomos
class LabelText extends StatelessWidget {
  final String text;

  LabelText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
    );
  }
}

class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  NumberField({super.key, required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
        hintText: 'Numero entero',
      ),
    );
  }
}

//Boton
class Button extends StatelessWidget{
  final String text;
  final VoidCallback onPressed;


  Button({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onPressed,
        child: Text(text),
    );
  }
}

//Etiqueta de resultado96
class ResultLabel extends StatelessWidget {
  final String text;

  ResultLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 18),
    );
  }
}

//Organisto
//declarar el estado
class Ejercicio4Card extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => Ejercicio4CardState();
}

//creo el estado
class Ejercicio4CardState extends State<Ejercicio4Card> {
  final List<TextEditingController> controllers =
      List.generate(10, (_) => TextEditingController());

  final Ejercicio4Controller ejercicio4Controller = Ejercicio4Controller();

  String resultado = '';

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void calcular() {
    setState(() {
      final inputs = controllers.map((c) => c.text).toList();
      resultado = ejercicio4Controller.calcular(inputs);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabelText('Ingrese 10 valores enteros'),
            SizedBox(height: 16),
            ...List.generate(
              controllers.length,
              (index) => Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: NumberField(
                  controller: controllers[index],
                  label: 'Valor ${index + 1}',
                ),
              ),
            ),
            SizedBox(height: 8),
            Button(onPressed: calcular, text: 'Calcular'),
            SizedBox(height: 16),
            ResultLabel(text: resultado),
          ],
        ),
      ),
    );
  }
}


//Pagina
class Ejercicio4Pagina extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Estadisticas de 10 valores'),
        backgroundColor: const Color.fromARGB(255, 103, 85, 134),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Ejercicio4Card(),
        ),
      ),
    );
  }
}