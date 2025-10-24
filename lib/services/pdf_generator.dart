import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';

class AtividadePDF {
  final String descricao;
  final String localizacao;
  final String status;
  final String porcentagem;

  AtividadePDF({
    required this.descricao,
    required this.localizacao,
    required this.status,
    required this.porcentagem,
  });
}

class LaborItem {
  final String tipo;  
  final String equipamento;  
  final int quantidade;

  LaborItem({required this.tipo, required this.equipamento, required this.quantidade});
}

class PDFGenerator {
  static Future<Uint8List> generate({
    required String contrato,
    required String area,
    required String objeto,
    required String engenheiro,
    required String orgao,
    required String periodo,
    required List<AtividadePDF> atividades,
    List<LaborItem>? laborItems,
    Uint8List? chartBytes, // gráfico capturado
    List<LaborItem>? maoDeObraSelecionada, // dados da mão de obra
    List<Color>? barColors, // cores das barras
  }) async {
    final pdf = pw.Document();

    final Uint8List logo1 = (await rootBundle.load('assets/logos/certare.png')).buffer.asUint8List();
    final Uint8List logo2 = (await rootBundle.load('assets/logos/quanta.png')).buffer.asUint8List();
    final Uint8List logo3 = (await rootBundle.load('assets/logos/governo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              // Cabeçalho
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(vertical: 6),
                alignment: pw.Alignment.center,
                child: pw.Text(
                  'SECRETARIA DE ESTADO DOS TRANSPORTES/SETRANS',
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                decoration: pw.BoxDecoration(
                  color: PdfColors.grey300,
                  border: pw.Border(
                    bottom: pw.BorderSide(width: 1, color: PdfColors.black),
                  ),
                ),
              ),

              // Logos
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: pw.BoxDecoration(
                  border: pw.Border(
                    bottom: pw.BorderSide(width: 1, color: PdfColors.black),
                  ),
                  color: PdfColors.white,
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Image(pw.MemoryImage(logo1), width: 130, height: 65),
                    pw.Image(pw.MemoryImage(logo2), width: 130, height: 65),
                    pw.Image(pw.MemoryImage(logo3), width: 130, height: 65),
                  ],
                ),
              ),

              // Informe Semanal
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                children: [
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(vertical: 6),
                    alignment: pw.Alignment.center,
                    child: pw.Text(
                      'INFORME SEMANAL DE SERVIÇOS - METRÔ DE TERESINA',
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey300,
                      border: pw.Border(
                        bottom: pw.BorderSide(width: 1, color: PdfColors.black),
                      ),
                    ),
                  ),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey300,
                      border: pw.Border(
                        bottom: pw.BorderSide(width: 1, color: PdfColors.black),
                      ),
                    ),
                    child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text('CONTRATO: Nº $contrato', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.Text('ÁREA: $area', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.Text('PERÍODO: $periodo', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      ],
                    ),
                  ),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.white,
                      border: pw.Border(
                        bottom: pw.BorderSide(width: 1, color: PdfColors.black),
                      ),
                    ),
                    child: pw.Text('1. Objeto: $objeto', style: pw.TextStyle(fontSize: 12)),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Container(
                    padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.white,
                      border: pw.Border(
                        bottom: pw.BorderSide(width: 1, color: PdfColors.black),
                      ),
                    ),
                    child: pw.Text(
                      '2. Evolução de Serviços / Planejamento',
                      style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
                    ),
                  ),
                  // Tabela de atividades
                  pw.Table(
                    border: pw.TableBorder.all(),
                    columnWidths: {
                      0: const pw.FlexColumnWidth(5),
                      1: const pw.FlexColumnWidth(2),
                      2: const pw.FlexColumnWidth(2),
                      3: const pw.FlexColumnWidth(1.5),
                    },
                    children: [
                      // Cabeçalho
                      pw.TableRow(
                        decoration: const pw.BoxDecoration(color: PdfColors.grey300),
                        children: [
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(6),
                            child: pw.Align(
                              alignment: pw.Alignment.center,
                              child: pw.Text(
                                'Descrição da Atividade',
                                style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
                              ),
                            ),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(6),
                            child: pw.Align(
                              alignment: pw.Alignment.center,
                              child: pw.Text(
                                'Localização',
                                style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
                              ),
                            ),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(6),
                            child: pw.Align(
                              alignment: pw.Alignment.center,
                              child: pw.Text(
                                'Status',
                                style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
                              ),
                            ),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(6),
                            child: pw.Align(
                              alignment: pw.Alignment.center,
                              child: pw.Text(
                                'Porcentagem',
                                style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Linhas de dados
                      ...atividades.map((a) {
                        PdfColor statusColor;
                        switch (a.status) {
                          case 'EXECUTADO':
                            statusColor = PdfColors.green;
                            break;
                          case 'EM ANDAMENTO':
                            statusColor = PdfColors.orange;
                            break;
                          case 'PARADO':
                            statusColor = PdfColors.red;
                            break;
                          case 'A FAZER':
                            statusColor = PdfColors.blue;
                            break;
                          default:
                            statusColor = PdfColors.grey300;
                        }

                        return pw.TableRow(
                          children: [
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(a.descricao, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(a.localizacao, style: const pw.TextStyle(fontSize: 10)),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.center,
                              color: statusColor,
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(
                                a.status,
                                style: pw.TextStyle(color: PdfColors.white, fontSize: 10, fontWeight: pw.FontWeight.bold),
                              ),
                            ),
                            pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text("${a.porcentagem}%", style: const pw.TextStyle(fontSize: 10)),
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ],
              ),

              // Área para o gráfico

            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}
