import 'package:calculadora/modelo/boton.dart';
import 'package:calculadora/modelo/visor.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Calculadora(), debugShowCheckedModeBanner: false,);
  }
}

class Calculadora extends StatefulWidget {
  const new({super.key});

  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Visor(),
          Row(
            children: [
              Boton(textoBoton: 7, tipoBoton: Colors.black,),
              Boton(textoBoton: 8,Colors.black,),
              Boton(textoBoton: 9,),
              Boton(textoBoton: "x", tipoBoton: Colors.orange,)
            ],
          ),
          Row(
            children: [
              Boton(textoBoton: 4,),
              Boton(textoBoton: 5,),
              Boton(textoBoton: 6,),
              Boton(textoBoton: "/",)
            ],
          ),
          Row(
            children: [
              Boton(textoBoton: 1,),
              Boton(textoBoton: 2,),
              Boton(textoBoton: 3,),
              Boton(textoBoton: "+",)
            ],
          ),
          Row(
            children: [
              Boton(textoBoton: "C",),
              Boton(textoBoton: 0,),
              Boton(textoBoton: "=",),
              Boton(textoBoton: "-",)
            ],
          )
        ],
      ),

    );
  }
}


// Row(
//                             children: [
//                               Text("Aqui va el visor")
//                             ],
//                           ),
//                           Container(
//                             child: Column(
//                               children: [
//                                 Row(
//                                   children: [
//                                     Text("Fila 1 de botones")
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text("Fila dos de botones")
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text("Fila 3 de botones")
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text("Fila 4 de botones")
//                                   ],
//                                 )
//                               ],
//                             ),
//                           )