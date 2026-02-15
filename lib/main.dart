import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('PDF Demo')),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              final pdf = pw.Document();
             
              // final imageBytes = await File('C:/Users/DELL/Downloads/flutter-svgrepo-com.svg').readAsBytes();
              // final image = pw.MemoryImage(imageBytes);
              pdf.addPage(
                pw.Page(
                  pageFormat: PdfPageFormat.a4.landscape,
                  build: (context) =>
                pw.Center(
                  child: pw.Container(
                    width: 600,
                    height: 800,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.blueAccent, width: 3),
                      borderRadius: pw.BorderRadius.circular(10),
                      color: PdfColors.white,
                    ),
                    child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.center,
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        // pw.Image( image, width: 100, height: 50),
                        // pw.SizedBox(height: 20),
                    
                        pw.Text(
                          'Certificate of Completion',
                          style: pw.TextStyle(fontSize: 32, fontWeight: pw.FontWeight.bold),
                        ),
                        pw.SizedBox(height: 10),
                        pw.Text(
                          "This certificate is Proudly Presented To",
                          style: pw.TextStyle(fontSize: 20),
                        ),
                        pw.SizedBox(height: 20),
                        pw.Text(
                          "Ahmed Ali",
                          style: pw.TextStyle(
                            fontSize: 28,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueAccent,
                          ),
                        ),
                        pw.SizedBox(height: 20),
                        pw.Text(
                          "For Successfully Completing The Flutter Course",
                          style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              );

             
              final output = await path_provider.getTemporaryDirectory();
              final file = File("${output.path}/example.pdf");
              await file.writeAsBytes(await pdf.save());

              // print("PDF saved at ${file.path}");

              await Printing.layoutPdf(
                onLayout: (format) {
                  return pdf.save();
                },
              );
            },
            child: const Text('Generate PDF'),
          ),
        ),
      ),
    );
  }
}
