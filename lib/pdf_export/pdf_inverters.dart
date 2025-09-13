import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:practice_2/pdf_export/invoice_model.dart';

Future<Uint8List> exportPdf(Invoice invoice) async {
  final pdf = pw.Document();

  pdf.addPage(pw.Page(build: (context) {
    return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Header
          pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(
              'SOGE',
              style: pw.TextStyle(
                color: PdfColors.green,
                fontSize: 24,
              ),
            ),
            pw.Text(
              'Solar Green Energy Cambodia',
              style: pw.TextStyle(
                color: PdfColors.black,
                fontSize: 18,
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Text(
              'កាលបរិច្ឆេទ',
              style: pw.TextStyle(
                color: PdfColors.black,
                fontSize: 16,
              ),
            ),
            pw.Text(
              'ស្ថានីយ៍',
              style: pw.TextStyle(
                color: PdfColors.black,
                fontSize: 16,
              ),
            ),
            pw.Text(
              'អាំងវែកទ័រ',
              style: pw.TextStyle(
                color: PdfColors.black,
                fontSize: 16,
              ),
            ),
          ]),
          pw.SizedBox(height: 10),
          // Title
          pw.Align(
              alignment: pw.Alignment.center,
              child: pw.Text(
                'របាយការណ៍ប្រវត្តិអាំងវែកទ័រ',
                style: pw.TextStyle(
                  color: PdfColors.black,
                  fontSize: 18,
                ),
              )),
          // Table
          pw.SizedBox(height: 5),
          pw.Table(
            border: pw.TableBorder.all(width: 1),
            columnWidths: {
              0: pw.FixedColumnWidth(30), // NO
              1: pw.FixedColumnWidth(80), // Date time
              2: pw.FlexColumnWidth(3), // PV
              3: pw.FlexColumnWidth(2), // Grid
              4: pw.FlexColumnWidth(4), // Output
            },
            children: [
              // header row
              pw.TableRow(children: [
                cellHeader(text: 'NO', color: PdfColors.black),
                cellHeader(text: 'Date time', color: PdfColors.black),
                pw.Column(children: [
                  cellHeader(text: 'PV', color: PdfColors.green),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
                    children: [
                      cellContent(text: 'V'),
                      cellContent(text: 'A'),
                      cellContent(text: 'kW'),
                    ],
                  ),
                ]),
                pw.Column(children: [
                  cellHeader(text: 'Grid', color: PdfColors.orange),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
                    children: [
                      cellContent(text: 'V'),
                      cellContent(text: 'A'),
                    ],
                  ),
                ]),
                pw.Column(children: [
                  cellHeader(text: 'Output', color: PdfColors.red),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
                    children: [
                      cellContent(text: 'V'),
                      cellContent(text: 'A'),
                      cellContent(text: 'kW'),
                      cellContent(text: 'Hz'),
                    ],
                  ),
                ]),
              ]),
              // content row
              pw.TableRow(children: [
                cellContent(text: '1'),
                cellContent(text: '12-02-2024'),
                pw.Row(children: [
                  cellContent(text: '1202300.3'),
                  cellContent(text: '1202300.3'),
                  cellContent(text: '1202300.3'),
                ]),
                pw.Row(children: [
                  cellContent(text: '1202300.3'),
                  cellContent(text: '1202300.3'),
                ]),
                pw.Row(children: [
                  cellContent(text: '1202300.3'),
                  cellContent(text: '1202300.3'),
                  cellContent(text: '1202300.3'),
                  cellContent(text: '1202300.3'),
                ]),
              ]),
            ],
          )
        ]);
  }));

  return pdf.save();
}

pw.Widget cellHeader({required String text, required PdfColor color}) {
  return pw.Padding(
    padding: pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
    child: pw.Text(text,
        style: pw.TextStyle(
            fontSize: 12, fontWeight: pw.FontWeight.bold, color: color)),
  );
}

pw.Widget cellContent({required String text}) {
  return pw.Padding(
    padding: pw.EdgeInsets.symmetric(horizontal: 2, vertical: 6),
    child: pw.Text(text,
        // overflow: pw.TextOverflow.visible,
        style: pw.TextStyle(
          fontSize: 9,
        )),
  );
}
