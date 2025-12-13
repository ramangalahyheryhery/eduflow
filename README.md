# EduFlow - Flutter + Backend PDF Analyse

## 1️⃣ Lancer le Backend

- Dossier backend : `backend/`
- Lancer Docker :
```bash
docker-compose up --build

2️⃣ Envoyer un PDF depuis Flutter

Exemple de fonction Flutter :

Future<void> sendPdf(File file) async {
  var request = http.MultipartRequest(
    'POST',
    Uri.parse('http://localhost:4000/analyse-pdf'),  #c'est url que l'on utilisant
  );
  request.files.add(await http.MultipartFile.fromPath(
    'file',
    file.path,
    contentType: MediaType('application', 'pdf'),
  ));
  var response = await request.send();
  var respStr = await response.stream.bytesToString();
  print(respStr);
}

3️⃣ Notes pour le développeur

Backend déjà dockerisé, pas besoin d’installer Node.js localement.

URL backend : http://localhost:4000/analyse-pdf

Méthode HTTP : POST, paramètre file (Multipart)


---


Backend déjà dockerisé, pas besoin d’installer Node.js localement.

URL backend : http://localhost:4000/analyse-pdf

Méthode HTTP : POST, paramètre file (Multipart)




Apres que nous faison l'analyse , veuillez faire cela : 

Pour un envoi réel, le dev Flutter doit remplacer la simulation par un POST vers le backend. (Exemple) :
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'dart:io';

Future<void> sendPdf(File file) async {
  var uri = Uri.parse('http://<IP_BACKEND>:4000/analyse-pdf'); // Remplacer par IP ou localhost
  var request = http.MultipartRequest('POST', uri);
  request.files.add(await http.MultipartFile.fromPath(
    'file',
    file.path,
    contentType: MediaType('application', 'pdf'),
  ));
  var response = await request.send();
  var respStr = await response.stream.bytesToString();
  print('Réponse backend : $respStr');
}

Nom du champ : 'file'

Méthode HTTP : POST

Format : Multipart