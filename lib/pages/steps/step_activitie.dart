import 'package:flutter/material.dart';
import '../../widgets/custom_text_field.dart';

class StepAtividades extends StatelessWidget {
  final TextEditingController descricaoController;
  final TextEditingController localizacaoController;
  final ValueNotifier<String> statusNotifier;
  final TextEditingController porcentagemController;

  const StepAtividades({
    super.key,
    required this.descricaoController,
    required this.localizacaoController,
    required this.statusNotifier,
    required this.porcentagemController,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> statusOptions = ['EM ANDAMENTO', 'EXECUTADO', 'PARADO', 'A FAZER'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          label: '7. Descrição da Atividade',
          controller: descricaoController,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          label: '8. Localização',
          controller: localizacaoController,
        ),
        const SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '9. Status',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF1A237E),),
            ),
            const SizedBox(height: 4),
            ValueListenableBuilder<String>(
              valueListenable: statusNotifier,
              builder: (context, value, _) {
                return DropdownButtonFormField<String>(
                  initialValue: value.isEmpty ? null : value,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  ),
                  hint: const Text('Selecione', style: TextStyle(color: Colors.grey),),
                  items: statusOptions
                      .map((status) => DropdownMenuItem(
                            value: status,
                            child: Text(status, style: TextStyle(color: Colors.black),),
                          ))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      statusNotifier.value = val;
                    }
                  },
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
        CustomTextField(
          label: '10. Porcentagem do Status',
          controller: porcentagemController,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}
