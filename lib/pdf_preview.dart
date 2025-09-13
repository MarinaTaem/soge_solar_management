import 'dart:ffi';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfPreview extends StatelessWidget {
  const PdfPreview({super.key});

  Future<Uint8List> generatePdf() async {
    final pdf = pw.Document();
    pw.Page(build: (pw.Context contex) {
      return pw.Center(
        child: pw.Text('Hello, this is a PDF previw!',
            style: pw.TextStyle(fontSize: 24)),
      );
    });
    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PDF Preview")),
      body: PdfPreview(),
    );
  }
}
