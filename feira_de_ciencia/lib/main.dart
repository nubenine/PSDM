
import 'package:material_ui/material_ui.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PantallaPrincipal(), debugShowCheckedModeBanner: false,);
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
        leading: IconButton(onPressed: () {
            Navigator.push<void>(
              context,
              MaterialPageRoute(builder: (context)=> const PantallaInformacion())
            );
        }, icon: Icon(Icons.info_outline)),
        title: Text("Feira de ciencia"),
        actions: [
          IconButton(onPressed: () {
            Navigator.push<void>(
              context, 
              MaterialPageRoute<void>(builder: (context) => const PantallaObradoiros()));
          }, icon: Icon(Icons.event)), 
          IconButton(onPressed: () {
            Navigator.push<void>(
              context,
              MaterialPageRoute(builder: (context) => const PantallaContadores())
            );
          }, icon: Icon(Icons.calculate))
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
        leading: IconButton(onPressed: () => {Navigator.pop(context)}, icon: Icon(Icons.arrow_back)),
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

class PantallaObradoiros extends StatefulWidget {
  const new({super.key});

  @override
  State<PantallaObradoiros> createState() => _PantallaObradoirosState();
}

class _PantallaObradoirosState extends State<PantallaObradoiros> {
  @override
  Widget build(BuildContext context) {
    final List<String> tituloObradoiros = ["Robots en movemento", "Quimica das cores", "Unha ollada ao Sol", "Enerxía do vento"];
    final List<String> horasObradoiros = ["10:15", "11:00", "12:00", "13:00"];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: Icon(Icons.arrow_back)),
        title: Center(child: Text("Obradoiros")),
        backgroundColor: Color.fromRGBO(63, 81, 181, 1),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: tituloObradoiros.length,
        itemBuilder: (context, indice){
          return ListTile(
            title: Text(tituloObradoiros[indice]),
            subtitle: Text(horasObradoiros[indice]),
          );
        }
        ),
    );
  }
}

class Boton extends StatefulWidget {
  final Color corTextoValor;
  final String textoBoton;
  final int cantidadeSumar;
  const new({super.key, required this.textoBoton, required this.cantidadeSumar, required this.corTextoValor});

  @override
  State<Boton> createState() => _BotonState();
}

class _BotonState extends State<Boton> {
  int _contador = 0;

  void incrementar(){
    setState(() {
      _contador+=widget.cantidadeSumar;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("$_contador", style: TextStyle(color: widget.corTextoValor),),
        ElevatedButton(onPressed: incrementar, child: Text(widget.textoBoton))
      ],
    );
  }
}

class Contador extends StatefulWidget {
  final Color corTextoValor;
  final Color corFondo;
  final double ancho;
  final double alto;
  final String textoBoton;
  final int valorInicial;
  final int cantidadeSumar;

  const new({super.key, required this.corTextoValor, required this.corFondo, required this.ancho, required this.alto, required this.textoBoton, required this.valorInicial, required this.cantidadeSumar});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.corFondo,
      padding: EdgeInsets.symmetric(
        horizontal: widget.ancho, 
        vertical: widget.alto),
      child: Boton(
        textoBoton: widget.textoBoton, 
        cantidadeSumar: widget.cantidadeSumar, 
        corTextoValor: widget.corTextoValor)
    );
  }
}

class PantallaContadores extends StatefulWidget {
  const new({super.key});

  @override
  State<PantallaContadores> createState() => _PantallaContadoresState();
}

class _PantallaContadoresState extends State<PantallaContadores> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => {Navigator.pop(context)}, icon: Icon(Icons.arrow_back)),
        title: Center(child: Text("Obradoiros")),
        backgroundColor: Color.fromRGBO(63, 81, 181, 1),
        foregroundColor: Colors.white,
      ),
      body: Center(child: Column(
        spacing:20.0,
        children: [
          Contador(
            corTextoValor: Colors.black, 
            corFondo: const Color.fromARGB(255, 183, 238, 119), 
            ancho: 200, alto: 100, 
            textoBoton: "Sumar 1 visita", 
            valorInicial: 0, 
            cantidadeSumar: 1),
          Contador(
            corTextoValor: const Color.fromARGB(255, 255, 255, 255), 
            corFondo: const Color.fromARGB(255, 80, 6, 219), 
            ancho: 220, alto: 110, 
            textoBoton: "Sumar 2 visitas", 
            valorInicial: 4, 
            cantidadeSumar: 2),
          Contador(
            corTextoValor: Colors.black, 
            corFondo: const Color.fromARGB(255, 183, 238, 119), 
            ancho: 240, alto: 120, 
            textoBoton: "Sumar 5 visitas", 
            valorInicial: 10, 
            cantidadeSumar: 5),
        ],
      )),
    );
  }
}

