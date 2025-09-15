import 'package:flutter/material.dart';
import 'package:methodchannel_app/model/message_model.dart.dart';
import 'package:methodchannel_app/viewmodel/message_viewmodel.dart.dart';


class MessageScreen extends StatelessWidget {
  final MessageViewModel  viewModel = MessageViewModel();

  MessageScreen({super.key});

  void _showMessage(BuildContext context, Future<MessageModel> Function() getMessage) async {
    final message = await getMessage();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Mensagem do Android"),
        content: Text(message.text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MethodChannel Exemplo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _showMessage(context, viewModel.getNativeMessage1),
              child: const Text("Mensagem 1"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _showMessage(context, viewModel.getNativeMessage2),
              child: const Text("Mensagem 2"),
            ),
          ],
        ),
      ),
    );
  }
}
