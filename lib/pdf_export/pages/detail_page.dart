import 'package:flutter/material.dart';
import 'package:practice_2/pdf_export/invoice_model.dart';
import 'package:practice_2/pdf_export/pages/pdf_preview_page.dart';

class DetailPage extends StatelessWidget {
  final Invoice invoice;
  const DetailPage({Key? key, required this.invoice}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(invoice.name),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => PdfPreviewPage(invoice: invoice),
            ),
          );
          // root bundle
        },
        child: Icon(Icons.picture_as_pdf),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Card(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Text(
                    'Customer',
                    style: Theme.of(context).textTheme.headlineLarge,
                  )),
                  Expanded(
                      child: Text(
                    invoice.customer,
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  )),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Card(
              child: Column(
                children: [
                  Text(
                    'Invoice Items',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  ...invoice.items.map((e) => ListTile(
                        title: Text(e.description),
                        trailing: Text(
                          e.cost.toStringAsFixed(2),
                        ),
                      )),
                  DefaultTextStyle.merge(
                      child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text('Total'),
                      Text(invoice.totalCost().toStringAsFixed(2))
                    ],
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
