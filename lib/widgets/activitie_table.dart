import 'package:flutter/material.dart';
import '../services/pdf_generator.dart';

class AtividadesTable extends StatelessWidget {
  final List<AtividadePDF> atividades;

  const AtividadesTable({super.key, required this.atividades});

  @override
  Widget build(BuildContext context) {
    if (atividades.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Text(
          'Nenhuma atividade adicionada.',
          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black54, fontSize: 13),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Atividades Adicionadas:',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Table(
            border: TableBorder.symmetric(
              inside: BorderSide(color: Colors.grey.shade300),
            ),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const {
              0: FlexColumnWidth(3),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(2),
              3: FlexColumnWidth(1),
            },
            children: [
              // Cabeçalho
              TableRow(
                decoration: BoxDecoration(color: Colors.blue.shade700),
                children: const [
                  Padding(
                    padding: EdgeInsets.all(6),
                    child: Text('Descrição',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white, fontSize: 11)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(6),
                    child: Text('Localização',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white, fontSize: 11)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(6),
                    child: Text('Status',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white, fontSize: 11)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(6),
                    child: Text('%',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white, fontSize: 11)),
                  ),
                ],
              ),
              // Linhas de dados
              ...atividades.map(
                (a) => TableRow(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(a.descricao, style: const TextStyle(fontSize: 12)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(a.localizacao, style: const TextStyle(fontSize: 12)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(a.status, style: const TextStyle(fontSize: 12)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(a.porcentagem, style: const TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
