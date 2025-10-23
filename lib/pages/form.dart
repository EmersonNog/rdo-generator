import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import '../services/pdf_generator.dart';
import '../widgets/activitie_table.dart';
import 'steps/step_activitie.dart';
import 'steps/step_header.dart';
import 'steps/step_labor.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  int _currentStep = 0;

  final _contratoController = TextEditingController();
  final _areaController = TextEditingController();
  final _objetoController = TextEditingController();
  final _engenheiroController = TextEditingController();
  final _orgaoController = TextEditingController();

  DateTime? _dataInicio;
  DateTime? _dataFim;

  // Lista de atividades
  final List<AtividadePDF> _atividades = [];
 
  final _descricaoController = TextEditingController();
  final _localizacaoController = TextEditingController();
  final _statusNotifier = ValueNotifier<String>('');
  final _porcentagemController = TextEditingController();

  final _maoDeObraNotifier = ValueNotifier<String>('');
  final _equipamentoNotifier = ValueNotifier<String>('');
  final TextEditingController _maoDeObraQtdController = TextEditingController();
  final TextEditingController _equipamentoQtdController = TextEditingController();


  @override
void dispose() {
  // Controllers do StepCabecalho
  _contratoController.dispose();
  _areaController.dispose();
  _objetoController.dispose();
  _engenheiroController.dispose();
  _orgaoController.dispose();

  // Controllers do StepAtividades
  _descricaoController.dispose();
  _localizacaoController.dispose();
  _porcentagemController.dispose();
  _statusNotifier.dispose();

  // Controllers do StepLabor
  _maoDeObraQtdController.dispose();
  _equipamentoQtdController.dispose();
  _maoDeObraNotifier.dispose();
  _equipamentoNotifier.dispose();

  super.dispose();
}


  void _continue() {
  if (_currentStep < 2) {  
    setState(() => _currentStep += 1);
  } else {
    _salvarFormulario();  
  }
}



  void _cancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    } else {
      Navigator.pop(context);
    }
  }

  void _adicionarAtividade() {
    if (_descricaoController.text.isEmpty &&
        _localizacaoController.text.isEmpty &&
        _statusNotifier.value.isEmpty &&
        _porcentagemController.text.isEmpty) return;

    setState(() {
      _atividades.add(
        AtividadePDF(
          descricao: _descricaoController.text,
          localizacao: _localizacaoController.text,
          status: _statusNotifier.value,
          porcentagem: _porcentagemController.text,
        ),
      );
      _descricaoController.clear();
      _localizacaoController.clear();
      _statusNotifier.value = '';
      _porcentagemController.clear();
    });
  }

  void _salvarFormulario() async {
    if (_descricaoController.text.isNotEmpty ||
        _localizacaoController.text.isNotEmpty ||
        _statusNotifier.value.isNotEmpty ||
        _porcentagemController.text.isNotEmpty) {
      // Adiciona última atividade se houver dados não salvos
      _adicionarAtividade();
    }

    final pdfData = await PDFGenerator.generate(
      contrato: _contratoController.text,
      area: _areaController.text,
      objeto: _objetoController.text,
      engenheiro: _engenheiroController.text,
      orgao: _orgaoController.text,
      periodo: _dataInicio != null && _dataFim != null
          ? '${DateFormat('dd/MM/yyyy').format(_dataInicio!)} à ${DateFormat('dd/MM/yyyy').format(_dataFim!)}'
          : '',
      atividades: _atividades,
    );

    await Printing.layoutPdf(onLayout: (_) => pdfData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulário RDO')),
      body: Form(
        key: _formKey,
        child: Stepper(
          currentStep: _currentStep,
          onStepContinue: _continue,
          onStepCancel: _cancel,
          controlsBuilder: (context, details) {
  final isLastStep = _currentStep == 2; // último step
  return Padding(
    padding: const EdgeInsets.only(top: 16),
    child: Row(
      children: [
        ElevatedButton(
          onPressed: details.onStepContinue,
          child: Text(isLastStep ? 'Salvar' : 'Continuar'),
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: details.onStepCancel,
          child: Text(_currentStep == 0 ? 'Cancelar' : 'Voltar'),
        ),
      ],
    ),
  );
},


          steps: [
            Step(
              title: const Text('Cabeçalho'),
              isActive: _currentStep >= 0,
              content: StepCabecalho(
                contratoController: _contratoController,
                areaController: _areaController,
                objetoController: _objetoController,
                engenheiroController: _engenheiroController,
                orgaoController: _orgaoController,
                dataInicio: _dataInicio,
                dataFim: _dataFim,
                onPickInicio: (picked) => setState(() => _dataInicio = picked),
                onPickFim: (picked) => setState(() => _dataFim = picked),
              ),
            ),
            Step(
              title: const Text('Atividades'),
              isActive: _currentStep >= 1,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StepAtividades(
                    descricaoController: _descricaoController,
                    localizacaoController: _localizacaoController,
                    statusNotifier: _statusNotifier,
                    porcentagemController: _porcentagemController,
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: _adicionarAtividade,
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar Atividade'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black, // fundo preto
                      foregroundColor: Colors.white, // texto e ícone branco
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(height: 12),
                  if (_atividades.isNotEmpty)
                    AtividadesTable(atividades: _atividades)

                ],
              ),
            ),

           Step(
  title: const Text('Labor'),
  isActive: _currentStep >= 2,
  content: StepLabor( 
  ),
),




          ],
        ),
      ),
    );
  }
}
