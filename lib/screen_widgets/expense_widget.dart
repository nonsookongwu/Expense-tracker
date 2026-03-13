import 'package:expense_tracker/widgets/expense_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

import '../models/expense.dart';

class ExpenseWidget extends StatefulWidget {
  const ExpenseWidget({super.key});

  @override
  State<ExpenseWidget> createState() {
    return _ExpenseWidgetState();
  }
}

class _ExpenseWidgetState extends State<ExpenseWidget> {
  final List<Expense> dummyData = [
    Expense(
      id: 1,
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      id: 2,
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.subscription,
    ),
  ];

  void _handleShowModal() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => NewExpense(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // print("context is $context");
    return Scaffold(
      appBar: AppBar(
        title: Text("Expense Tracker"),
        actions: [IconButton(onPressed: _handleShowModal, icon: Icon(Icons.add))],
      ),
      body: Center(
        child: Column(
          children: [
            Text("charts"),
            Expanded(child: ExpenseList(expenses: dummyData)),
          ],
        ),
      ),
    );
  }
}
