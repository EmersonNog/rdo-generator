import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class LaborItem {
  String nome;
  int quantidade;

  LaborItem({required this.nome, this.quantidade = 0});
}

class StepLabor extends StatefulWidget {
  const StepLabor({super.key});

  @override
  State<StepLabor> createState() => _StepLaborState();
}

class _StepLaborState extends State<StepLabor> {
  final List<String> maoDeObraOptions = [
    'CARPINTEIRO',
    'ARMADOR',
    'PEDREIRO',
    'SERVENTE',
    'BOMBEIRO HIDRAULICO',
    'ELETRICISTA',
    'ENCARREGADO - DRENAGEM',
    'ENCARREGADO - SUPERESTRUTURA',
    'ENCARREGADO - TERRAPLENAGEM',
    'OPERADOR DE MAQUINAS',
    'ALMOXARIFE',
    'TÉC. SEGURANÇA DO TRABALHO',
    'TOPOGRAFO',
    'LABORATORISTA',
  ];

  final List<String> equipamentoOptions = [
    'VAGÃO HOPPER',
    'RETROESCAVEDEIRA',
    'MOTONIVELADORA',
    'ROLO COMPACTADOR - PÉ DE CARNEIRO',
    'ROLO LISO',
    'ESCAVADEIRA HIDRAULICA',
    'CAMINHÃO PIPA',
    'TRATOR COM GRADE',
    'CAMINHÃO MUNCK',
  ];

  final List<Color> barColors = [
    Colors.orange,
    Colors.blue,
    Colors.green,
    Colors.purple,
    Colors.red,
    Colors.teal,
    Colors.amber,
    Colors.indigo,
    Colors.cyan,
    Colors.pink,
    Colors.lime,
    Colors.brown,
    Colors.deepOrange,
    Colors.lightBlue,
    Colors.deepPurple,
  ];
 
  final List<LaborItem> maoDeObraSelecionada = [];
  final List<LaborItem> equipamentoSelecionado = [];
 
  String? maoDeObraEscolhido;
  final TextEditingController maoDeObraQtdController = TextEditingController();

  String? equipamentoEscolhido;
  final TextEditingController equipamentoQtdController = TextEditingController();
 
  List<Map<String, dynamic>> getLaborData() {
    return [
      {
        'maoDeObra': maoDeObraSelecionada
            .map((e) => {'nome': e.nome, 'quantidade': e.quantidade})
            .toList(),
        'equipamento': equipamentoSelecionado
            .map((e) => {'nome': e.nome, 'quantidade': e.quantidade})
            .toList(),
      }
    ];
  }

  @override
  void dispose() {
    maoDeObraQtdController.dispose();
    equipamentoQtdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [ 
        const Text('Mão de Obra', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF1A237E))),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DropdownButtonFormField<String>(
                initialValue: maoDeObraEscolhido,
                isExpanded: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  hintText: 'Selecione', 
                ),
                items: maoDeObraOptions
                    .map((item) => DropdownMenuItem(value: item, child: Text(item, style: TextStyle(fontSize: 14, color: Colors.black),)))
                    .toList(),
                onChanged: (val) => setState(() => maoDeObraEscolhido = val),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: TextFormField(
                controller: maoDeObraQtdController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Qtd',
                  isDense: true,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  contentPadding: EdgeInsets.symmetric(horizontal: 1, vertical: 16),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle, color: Colors.green),
              onPressed: () {
                if (maoDeObraEscolhido != null &&
                    maoDeObraQtdController.text.isNotEmpty) {
                  setState(() {
                    maoDeObraSelecionada.add(
                      LaborItem(
                        nome: maoDeObraEscolhido!,
                        quantidade: int.tryParse(maoDeObraQtdController.text) ?? 0,
                      ),
                    );
                    maoDeObraEscolhido = null;
                    maoDeObraQtdController.clear();
                  });
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
          if (maoDeObraSelecionada.isNotEmpty)
            SizedBox(
  height: 300,
  child: Column(
    children: [
      Expanded(
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: maoDeObraSelecionada
                    .map((e) => e.quantidade.toDouble())
                    .reduce((a, b) => a > b ? a : b) +
                2,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              show: true,
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: true),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false), // sem nomes no eixo X
              ),
            ),
            gridData: FlGridData(show: true),
            borderData: FlBorderData(show: false),
            barGroups: maoDeObraSelecionada
                .asMap()
                .map<int, BarChartGroupData>((index, item) {
                  return MapEntry(
                    index,
                    BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: item.quantidade.toDouble(),
                          color: barColors[index % barColors.length],
                          width: 18,
                          borderRadius: BorderRadius.zero,
                        ),
                      ],
                    ),
                  );
                })
                .values
                .toList(),
          ),
        ),
      ),
      const SizedBox(height: 8),
      // Legenda
      Wrap(
        spacing: 8,
        runSpacing: 4,
        children: maoDeObraSelecionada
            .asMap()
            .map((index, item) {
              return MapEntry(
                index,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      color: barColors[index % barColors.length],
                    ),
                    const SizedBox(width: 4),
                    Text(item.nome, style: const TextStyle(fontSize: 10, color: Colors.black)),
                  ],
                ),
              );
            })
            .values
            .toList(),
      ),
    ],
  ),
),

        ...maoDeObraSelecionada.map((e) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              e.nome,
              style: const TextStyle(fontSize: 12, color: Colors.black),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              'Qtd: ${e.quantidade}',
              style: const TextStyle(fontSize: 12, color: Colors.black),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: Colors.red),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => setState(() => maoDeObraSelecionada.remove(e)),
          ),
        ],
      ),
    )),

        const SizedBox(height: 12),
 
        const Text('Equipamento', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF1A237E),),),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DropdownButtonFormField<String>(
                initialValue: equipamentoEscolhido,
                isExpanded: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  hintText: 'Selecione',
                ),
                items: equipamentoOptions
                    .map((item) => DropdownMenuItem(value: item, child: Text(item, style: TextStyle(color: Colors.black, fontSize: 14),),),)
                    .toList(),
                onChanged: (val) => setState(() => equipamentoEscolhido = val),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: TextFormField(
                controller: equipamentoQtdController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Qtd',
                  isDense: true,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  contentPadding: EdgeInsets.symmetric(horizontal: 1, vertical: 16),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle, color: Colors.green),
              onPressed: () {
                if (equipamentoEscolhido != null &&
                    equipamentoQtdController.text.isNotEmpty) {
                  setState(() {
                    equipamentoSelecionado.add(
                      LaborItem(
                        nome: equipamentoEscolhido!,
                        quantidade: int.tryParse(equipamentoQtdController.text) ?? 0,
                      ),
                    );
                    equipamentoEscolhido = null;
                    equipamentoQtdController.clear();
                  });
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 8), 
        ...equipamentoSelecionado.map((e) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            margin: const EdgeInsets.symmetric(vertical: 2),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    e.nome,
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Qtd: ${e.quantidade}',
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 18, color: Colors.red),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () => setState(() => equipamentoSelecionado.remove(e)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
