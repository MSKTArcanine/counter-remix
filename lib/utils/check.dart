import 'package:flutter/widgets.dart';

int checkV(String v, Function showError, TextEditingController controller) {
  final newV = int.tryParse(v);
  if (newV == null) {
    return showError("Le field doit être rempli", controller);
  }
  if (newV <= 0 || newV >= 100) {
    return showError("De 1 à 99", controller);
  }
  return newV;
}
