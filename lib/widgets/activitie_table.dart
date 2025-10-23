import 'package:flutter/material.dart';
import '../services/pdf_generator.dart';

class Atividade {
  final String descricao;
  final String localizacao;
  final String status;
  final String porcentagem;

  Atividade({
    required this.descricao,
    required this.localizacao,
    required this.status,
    required this.porcentagem,
  });
}

class AtividadesTable extends StatelessWidget {
  final List<AtividadePDF> atividades; // Alterado de Atividade para AtividadePDF

  const AtividadesTable({super.key, required this.atividades});

  @override
  Widget build(BuildContext context) {
    if (atividades.isEmpty) {
      return const Text('Nenhuma atividade adicionada.');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Atividades Adicionadas:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Table(
          border: TableBorder.all(color: Colors.grey.shade300),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          columnWidths: const {
            0: FlexColumnWidth(3),
            1: FlexColumnWidth(2),
            2: FlexColumnWidth(2),
            3: FlexColumnWidth(1),
          },
          children: [
            const TableRow(
              decoration: BoxDecoration(color: Colors.grey),
              children: [
                Padding(
                  padding: EdgeInsets.all(6),
                  child: Text('Descrição', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Padding(
                  padding: EdgeInsets.all(6),
                  child: Text('Localização', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Padding(
                  padding: EdgeInsets.all(6),
                  child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Padding(
                  padding: EdgeInsets.all(6),
                  child: Text('%', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            ...atividades.map(
              (a) => TableRow(
                children: [
                  Padding(padding: const EdgeInsets.all(6), child: Text(a.descricao)),
                  Padding(padding: const EdgeInsets.all(6), child: Text(a.localizacao)),
                  Padding(padding: const EdgeInsets.all(6), child: Text(a.status)),
                  Padding(padding: const EdgeInsets.all(6), child: Text(a.porcentagem)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
