import 'package:material_ui/material_ui.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PantallaInformacion(), debugShowCheckedModeBanner: false,);
  }
}

class PantallaPrincipal extends StatefulWidget {
  const new({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: ()=>{}, icon: Icon(Icons.info_outline)),
        title: Text("Feira de ciencia"),
        actions: [
          IconButton(onPressed: () => {}, icon: Icon(Icons.event)), 
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.calculate))
        ],
        backgroundColor: Color.fromRGBO(63, 81, 181, 1),
        foregroundColor: Colors.white, //pedinlle o código do color á IA mediante unha captura dos apuntes
      ),
      body: Center(child: Text("Dámosche a benvida á Feira de ciencia!"),),
    );
  }
}

class PantallaInformacion extends StatefulWidget {
  const new({super.key});

  @override
  State<PantallaInformacion> createState() => _PantallaInformacionState();
}

class _PantallaInformacionState extends State<PantallaInformacion> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => {}, icon: Icon(Icons.arrow_back)),
        title: Center(child: Text("Información")),
        backgroundColor: Color.fromRGBO(63, 81, 181, 1),
        foregroundColor: Colors.white,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.science_outlined, size: 50.0,),
            ),
          ],),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 0.0, right: 8.0, top: 8.0, bottom: 8.0),
                child: Text("Feira de ciencia", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
              ),
              Text("Lugar: pavillón municipal"),
              Text("Horario de 10:00 a 14:00")
            ],
          )
          
        ],
      ),
    );
  }
}