import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/tarefa.dart';

class ConteudoFormDialog extends StatefulWidget {
  final Tarefa? tarefaAtual;

  const ConteudoFormDialog({super.key, this.tarefaAtual});

  @override
  ConteudoFormDialogState createState() => ConteudoFormDialogState();
}

class ConteudoFormDialogState extends State<ConteudoFormDialog> {
  final formKey = GlobalKey<FormState>();
  final descricaoController = TextEditingController();
  final prazoController = TextEditingController();
  final prazoFormat = DateFormat('dd/MM/yyyy');

  @override
  void initState() {
    super.initState();
    if (widget.tarefaAtual != null) {
      descricaoController.text = widget.tarefaAtual!.descricao;
      prazoController.text = widget.tarefaAtual!.prazoFormatado;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: descricaoController,
            decoration: const InputDecoration(labelText: 'Descrição'),
            validator: (String? valor) {
              if (valor == null || valor.isEmpty) {
                return 'Informe a descrição';
              }
              return null;
            },
          ),
          TextFormField(
            controller: prazoController,
            decoration: InputDecoration(
              labelText: 'Prazo',
              prefixIcon: IconButton(
                onPressed: _mostrarCalendario,
                icon: const Icon(Icons.calendar_today),
              ),
              suffixIcon: IconButton(
                onPressed: () => prazoController.clear(),
                icon: const Icon(Icons.close),
              ),
            ),
            readOnly: true,
          ),
        ],
      ),
    );
  }

  void _mostrarCalendario() {
    final dataFormatada = prazoController.text;
    DateTime data = DateTime.now();

    if (dataFormatada.isNotEmpty) {
      data = prazoFormat.parse(dataFormatada);
    }

    showDatePicker(
      context: context,
      initialDate: data,
      firstDate: data.subtract(const Duration(days: 60)),
      lastDate: data.add(const Duration(days: 60)),
    ).then((DateTime? dataSelecionada) {
      if (dataSelecionada != null) {
        setState(() {
          prazoController.text = prazoFormat.format(dataSelecionada);
        });
      }
    });
  }

  bool dadosValidados() => formKey.currentState?.validate() == true;

  Tarefa get novaTarefa => Tarefa(
    id: widget.tarefaAtual?.id ?? 0,
    descricao: descricaoController.text,
    prazo: prazoController.text.isEmpty
        ? null
        : prazoFormat.parse(prazoController.text),
  );
}