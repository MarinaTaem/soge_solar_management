import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:practice_2/pdf_export/invoice_model.dart';

Future<Uint8List> makePdf(Invoice invoice) async {
  final pdf = Document();
  // final imageLogo = MemoryImage(
  //     (await rootBundle.load('assets/forbes_logo.svg')).buffer.asUint8List());
  pdf.addPage(
    Page(
      build: (context) {
        return Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Attention to: ${invoice.customer}'),
                Text(invoice.address),
              ],
            ),
            // SizedBox(
            //   height: 150,
            //   width: 150,
            //   child: Image(imageLogo),
            // )
          ]),
          Table(
            border: TableBorder.all(color: PdfColors.black),
            children: [
              // the first row just contains a phrase 'INVOICE FOR PAYMENT'
              TableRow(
                children: [
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'INVOICE FOR PAYMENT',
                      style: Theme.of(context).header4,
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
              // the ramaining rows contain each item form the invoice, and uses the
              // map operator (the ..) to include the items in the list
              ...invoice.items.map(
                // each new line item for the invoice should  be rendered on a nw ThableRow
                (e) => TableRow(
                  children: [
                    // we can use an expanded widget, and use the flex parameter to specify
                    // how wide this particular widget should be. With a flex parameter of 2
                    // the description widget will be 66% of the available width.
                    Expanded(
                      child: PaddedText(e.description),
                      flex: 2,
                    ),
                  ],
                ),
              ),
              // after the itemized breakdown of costs, show the tax aboumnt for this invoice
              // in this case, it's just 10% of the invoice amount
              TableRow(
                children: [
                  PaddedText('TOTAL', align: TextAlign.right),
                  PaddedText('\$${invoice.totalCost()}'),
                ],
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'THANK YOU FOR YOUR BUSINESS!',
              style: Theme.of(context).header2,
            ),
          ),

          //
          Text(
              'Please forward the below slip to your accounts payable department.'),
          // create a divider that is 1 unit high and make the appearance of
          //the line dashed
          Divider(
            height: 1,
            borderStyle: BorderStyle.dashed,
          ),
          // space out the invoice appropriately
          Table(border: TableBorder.all(color: PdfColors.black), children: [
            TableRow(
              children: [
                PaddedText('Account Nubmer'),
                PaddedText('1234 1234'),
              ],
            ),
            TableRow(
              children: [
                PaddedText('Account Name'),
                PaddedText('ADAM FAMILY TRUST'),
              ],
            ),
            TableRow(
              children: [
                PaddedText('Total Amount to be Paid'),
                PaddedText(
                    '\$${(invoice.totalCost() * 1.1).toStringAsFixed(2)}'),
              ],
            ),
          ]),
          // add a final instruction about how check should be created
          // center align and italicize this text to draw the reader's attenion
          // to it.
          Padding(
            padding: EdgeInsets.all(30),
            child: Text(
              'Please ensure all checks are payable to the ADAM FAMILY TRUST.',
              style: Theme.of(context).header3.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
              textAlign: TextAlign.center,
            ),
          )
        ]);
      },
    ),
  );

  return pdf.save();
}

Widget PaddedText(
  final String text, {
  final TextAlign align = TextAlign.left,
}) =>
    Padding(
      padding: EdgeInsets.all(10),
      child: Text(
        text,
        textAlign: align,
      ),
    );
