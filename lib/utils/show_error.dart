import 'package:counter_remix/dialog_error.dart';
import 'package:flutter/material.dart';

void showError(
  String message,
  TextEditingController controller,
  BuildContext context,
) {
  showDialog(
    context: context,
    builder: (_) => ErrorDialog(content: message),
  );
  controller.clear();
}
