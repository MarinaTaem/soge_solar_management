import 'package:flutter/material.dart';
import 'package:practice_2/pdf_export/invoice_model.dart';
import 'package:practice_2/pdf_export/pdf_export.dart';
import 'package:practice_2/pdf_export/pdf_inverters.dart';
import 'package:printing/printing.dart';

class PdfPreviewPage extends StatelessWidget {
  final Invoice invoice;
  const PdfPreviewPage({Key? key, required this.invoice}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PDF Preview'),
      ),
      body: PdfPreview(
        build: (context) => exportPdf(invoice),
      ),
    );
  }
}
