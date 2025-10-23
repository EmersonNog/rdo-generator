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

  // Listas de itens adicionados
  final List<LaborItem> maoDeObraSelecionada = [];
  final List<LaborItem> equipamentoSelecionado = [];

  // Controllers temporários para adicionar novos itens
  String? maoDeObraEscolhido;
  final TextEditingController maoDeObraQtdController = TextEditingController();

  String? equipamentoEscolhido;
  final TextEditingController equipamentoQtdController = TextEditingController();

  // Método para pegar dados completos para o PDF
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
        // Mão de obra
        const Text('Mão de obra', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DropdownButtonFormField<String>(
                value: maoDeObraEscolhido,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  hintText: 'Selecione a Mão de Obra',
                ),
                items: maoDeObraOptions
                    .map((item) => DropdownMenuItem(value: item, child: Text(item)))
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
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Qtd',
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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
        const SizedBox(height: 8),
        // Lista de itens adicionados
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
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              'Qtd: ${e.quantidade}',
              style: const TextStyle(fontSize: 12),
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

        // Equipamento
        const Text('Equipamento', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DropdownButtonFormField<String>(
                value: equipamentoEscolhido,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  hintText: 'Selecione o Equipamento',
                ),
                items: equipamentoOptions
                    .map((item) => DropdownMenuItem(value: item, child: Text(item)))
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
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Qtd',
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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
        // Lista de itens adicionados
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
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              'Qtd: ${e.quantidade}',
              style: const TextStyle(fontSize: 12),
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
    )),
      ],
    );
  }
}
