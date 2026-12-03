import 'package:material_ui/material_ui.dart';

class Visor extends StatefulWidget {
  const new({super.key});

  @override
  State<Visor> createState() => _VisorState();
}

class _VisorState extends State<Visor> {
  @override
  Widget build(BuildContext context) {
    return  
    Container(
      color: Colors.black,
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          Text("0", style: TextStyle(color: Colors.white, fontSize: 100),)
        ],
      )
    );
    
  }
}