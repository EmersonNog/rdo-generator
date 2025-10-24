import 'package:flutter/material.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/period_field.dart'; 

class StepCabecalho extends StatelessWidget {
  final TextEditingController contratoController;
  final TextEditingController areaController;
  final TextEditingController objetoController;
  final TextEditingController engenheiroController;
  final TextEditingController orgaoController;

  final DateTime? dataInicio;
  final DateTime? dataFim;
  final ValueChanged<DateTime> onPickInicio;
  final ValueChanged<DateTime> onPickFim;

  const StepCabecalho({
    super.key,
    required this.contratoController,
    required this.areaController,
    required this.objetoController,
    required this.engenheiroController,
    required this.orgaoController,
    required this.dataInicio,
    required this.dataFim,
    required this.onPickInicio,
    required this.onPickFim,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          label: '1. Contrato',
          controller: contratoController,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          label: '2. Área',
          controller: areaController,
        ),
        const SizedBox(height: 8),
        PeriodField(
          dataInicio: dataInicio,
          dataFim: dataFim,
          onPickInicio: onPickInicio,
          onPickFim: onPickFim,
        ),
        const SizedBox(height: 20),
        CustomTextField(
          label: '4. Objeto',
          controller: objetoController,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          label: '5. Engenheiro Supervisor',
          controller: engenheiroController,
        ),
        const SizedBox(height: 8),
        CustomTextField(
          label: '6. Órgão',
          controller: orgaoController,
        ),
      ],
    );
  }
}
