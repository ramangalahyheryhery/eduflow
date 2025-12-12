import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:http_parser/http_parser.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Fonction pour envoyer le PDF
Future<void> sendPdf(File file) async {
  var request = http.MultipartRequest(
    'POST',
    Uri.parse('http://localhost:4000/analyse-pdf'),
  );

  request.files.add(await http.MultipartFile.fromPath(
    'file',
    file.path,
    contentType: MediaType('application', 'pdf'),
  ));

  try {
    var response = await request.send();

    if (response.statusCode == 200) {
      print('PDF envoyé avec succès !');
      var respStr = await response.stream.bytesToString();
      print(respStr);
    } else {
      print('Erreur : ${response.statusCode}');
    }
  } catch (e) {
    print('Erreur lors de l’envoi : $e');
  }
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          File file = File('/home/tiavina/Bureau/eduflow/test.pdf'); 
          await sendPdf(file);
        },
        tooltip: 'Envoyer PDF',
        child: const Icon(Icons.upload_file),
      ),
    );
  }
}

