import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Microatividade 3 - Layouts'),
        ),
        body: Center(
          // Utilizando a estrutura exata exigida pelo passo 3:
          // Row para alinhar horizontalmente de forma uniforme
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min, // Evita ocupar toda a altura
                children: const <Widget>[
                  Icon(Icons.call, color: Colors.blue), 
                  Text('CALL', style: TextStyle(color: Colors.blue))
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: const <Widget>[
                  Icon(Icons.directions, color: Colors.blue), 
                  Text('ROUTE', style: TextStyle(color: Colors.blue))
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: const <Widget>[
                  Icon(Icons.share, color: Colors.blue), 
                  Text('SHARE', style: TextStyle(color: Colors.blue))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
