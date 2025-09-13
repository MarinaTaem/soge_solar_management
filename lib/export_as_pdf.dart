import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_to_pdf/flutter_to_pdf.dart';
import 'package:path_provider/path_provider.dart';

class PdfExample extends StatelessWidget {
  final exportDelegate = ExportDelegate();

  PdfExample({super.key});

  Future<void> exportPdf(ExportDelegate exportDelegate) async {
    // Generate the PDF document
    final pdf = await exportDelegate.exportToPdfDocument('frame1');

    // Get writable directory
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/example.pdf");

    // Save PDF to file
    await file.writeAsBytes(await pdf.save());
    print("PDF saved at: ${file.path}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PDF Export Example")),
      body: Center(
        child: ExportFrame(
          frameId: 'frame1',
          exportDelegate: exportDelegate,
          child: Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue,
            child: const Text(
              "This will be exported to PDF",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Generate the PDF document
          final pdf = await exportDelegate.exportToPdfDocument('frame1');

          // Get writable directory
          final dir = await getApplicationDocumentsDirectory();
          final file = File("${dir.path}/example.pdf");

          // Save PDF to file
          await file.writeAsBytes(await pdf.save());
          print("PDF saved at: ${file.path}");
        },
        // () async {
        //   final pdf = await exportDelegate.exportToPdfDocument('frame1');
        //   // Do something with the pdf document (save, share, etc.)
        //   final file = File("example.pdf");
        //   await file.writeAsBytes(await pdf.save());
        // },
        child: const Icon(Icons.picture_as_pdf),
      ),
    );
  }
}
