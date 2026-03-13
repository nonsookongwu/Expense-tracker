import 'package:flutter/material.dart';

import 'screen_widgets/expense_widget.dart';

void main() {
  runApp(MaterialApp(theme: ThemeData(useMaterial3: true), home: ExpenseWidget()));
}
