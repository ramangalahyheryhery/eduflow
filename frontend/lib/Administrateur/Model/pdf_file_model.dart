import 'dart:io';

class PDFFile {
  final File file;
  final String name;
  final int size;

  PDFFile({
    required this.file,
    required this.name,
    required this.size,
  });

  factory PDFFile.fromPath(String path) {
    final file = File(path);
    return PDFFile(
      file: file,
      name: path.split('/').last,
      size: file.lengthSync(),
    );
  }
}
