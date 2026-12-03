import 'package:calculadora/main.dart';
import 'package:material_ui/material_ui.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp();
  }
}

void seleccionar(){
  
}

class Boton extends StatefulWidget {
  final dynamic textoBoton;
  final Color tipoBoton;
  const new({super.key, required this.textoBoton, required this.tipoBoton});

  @override
  State<Boton> createState() => _BotonState();
}

class _BotonState extends State<Boton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () => {}, style: ElevatedButton.styleFrom(
      shape: CircleBorder(side: BorderSide.none),
      backgroundColor: widget.tipoBoton
    ), child: Text("${widget.textoBoton}"));
  }
}