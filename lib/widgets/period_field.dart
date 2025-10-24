import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PeriodField extends StatelessWidget {
  final DateTime? dataInicio;
  final DateTime? dataFim;
  final ValueChanged<DateTime> onPickInicio;
  final ValueChanged<DateTime> onPickFim;

  const PeriodField({
    super.key,
    required this.dataInicio,
    required this.dataFim,
    required this.onPickInicio,
    required this.onPickFim,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd/MM').format(date);
  }

  @override
  Widget build(BuildContext context) { 
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          '3. Período',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF1A237E),),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: dataInicio ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) onPickInicio(picked);
                },
                child: AbsorbPointer(
                  child: TextFormField(
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Início',
                      labelStyle: TextStyle(color: Colors.grey),
                      border: const OutlineInputBorder(),
                      suffixIcon: const Icon(Icons.calendar_today),
                      hintText: dataInicio != null ? _formatDate(dataInicio) : 'Selecione a data', 
                    ),
                    controller: TextEditingController(
                        text: dataInicio != null ? _formatDate(dataInicio) : ''),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: dataFim ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) onPickFim(picked);
                },
                child: AbsorbPointer(
                  child: TextFormField(
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Fim',
                      labelStyle: TextStyle(color: Colors.grey),
                      border: const OutlineInputBorder(),
                      suffixIcon: const Icon(Icons.calendar_today),
                      hintText: dataFim != null ? _formatDate(dataFim) : 'Selecione a data',
                    ),
                    controller: TextEditingController(
                        text: dataFim != null ? _formatDate(dataFim) : ''),
                  ),
                ),
              ),
            ),
          ],
        ), 
      ],
    );
  }
}
