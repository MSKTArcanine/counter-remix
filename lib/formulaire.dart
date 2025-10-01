import 'package:counter_remix/dialog_error.dart';
import 'package:counter_remix/utils/check.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Formulaire extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();
  final Function(int) onSubmit;

  Formulaire({super.key, required this.onSubmit});
  @override
  Widget build(BuildContext context) {
    void showError(String message, TextEditingController controller) {
      showDialog(
        context: context,
        builder: (_) => ErrorDialog(content: message),
      );
      controller.clear();
    }

    return Form(
      child: Column(
        children: [
          TextFormField(
            controller: _controller,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            keyboardType: TextInputType.number,
            onFieldSubmitted: (v) {
              onSubmit(checkV(v, showError, _controller));
            },
          ),
          IconButton(
            onPressed: () => _controller.clear(),
            icon: const Icon(Icons.loop),
          ),
        ],
      ),
    );
  }
}
