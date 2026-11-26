import 'package:material_ui/material_ui.dart';


void main(List<String> args) {
  runApp(MiApp());
}


class MiApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Fiestra1(), debugShowCheckedModeBanner: false,);
  }
}




class Fiestra1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fiestra 1"),),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push<void>(context, MaterialPageRoute(builder: (context)=>Fiestra2()));
            print("pulsao");
        }
        
         , child: Text("Ir á fiestra 2")),
      ),
    );
  }
}


class Fiestra2 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fiestra 1"),),
      body: Center(
        child: ElevatedButton(onPressed: () => Navigator.pop(context)
         , child: Text("Ir á fiestra 1")),
      ),
    );
  }
}

