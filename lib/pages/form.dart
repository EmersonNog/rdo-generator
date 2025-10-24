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
    _contratoController.dispose();
    _areaController.dispose();
    _objetoController.dispose();
    _engenheiroController.dispose();
    _orgaoController.dispose();

    _descricaoController.dispose();
    _localizacaoController.dispose();
    _porcentagemController.dispose();
    _statusNotifier.dispose();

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
      backgroundColor: const Color(0xFFEFEFEF),
      appBar: AppBar(
        title: const Text('Formulário RDO', style: TextStyle(color: Colors.white),),
        backgroundColor: const Color(0xFF1A237E),
        elevation: 4,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF1A237E), // cor do Step ativo
              ),
              textTheme: const TextTheme(
                bodyMedium: TextStyle(fontSize: 16),
              ),
            ),
            child: Stepper(
              currentStep: _currentStep,
              onStepContinue: _continue,
              onStepCancel: _cancel,
              elevation: 4,
              type: StepperType.vertical,
              controlsBuilder: (context, details) {
                final isLastStep = _currentStep == 2;
                return Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A237E),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 4,
                        ),
                        child: Text(
                          isLastStep ? 'Salvar' : 'Continuar',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: details.onStepCancel,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                        ),
                        child: Text(
                          _currentStep == 0 ? 'Cancelar' : 'Voltar',
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1A237E)),
                        ),
                      ),
                    ],
                  ),
                );
              },
              steps: [
                Step(
                  title: const Text('Cabeçalho', style: TextStyle(color: Color(0xFF1A237E),),),
                  isActive: _currentStep >= 0,
                  content: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: StepCabecalho(
                        contratoController: _contratoController,
                        areaController: _areaController,
                        objetoController: _objetoController,
                        engenheiroController: _engenheiroController,
                        orgaoController: _orgaoController,
                        dataInicio: _dataInicio,
                        dataFim: _dataFim,
                        onPickInicio: (picked) =>
                            setState(() => _dataInicio = picked),
                        onPickFim: (picked) =>
                            setState(() => _dataFim = picked),
                      ),
                    ),
                  ),
                ),
                Step(
                  title: const Text('Atividades', style: TextStyle(color: Color(0xFF1A237E),),),
                  isActive: _currentStep >= 1,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: StepAtividades(
                            descricaoController: _descricaoController,
                            localizacaoController: _localizacaoController,
                            statusNotifier: _statusNotifier,
                            porcentagemController: _porcentagemController,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: _adicionarAtividade,
                        icon: const Icon(Icons.add),
                        label: const Text('Adicionar Atividade'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          textStyle: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13),),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_atividades.isNotEmpty)
                        AtividadesTable(atividades: _atividades)
                    ],
                  ),
                ),
                Step(
                  title: const Text('Mão de Obra e Equipamentos', style: TextStyle(color: Color(0xFF1A237E),),),
                  isActive: _currentStep >= 2,
                  content: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: StepLabor(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
