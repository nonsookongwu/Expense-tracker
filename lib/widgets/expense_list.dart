import 'package:expense_tracker/widgets/expense_card.dart';
import 'package:flutter/material.dart';

import '../models/expense.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expenses,
    required this.onDismissExpense,
  });

  final List<Expense> expenses;
  final void Function(Expense expense) onDismissExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) => Dismissible(
        background: Container(color: Theme.of(context).colorScheme.primaryContainer,),
        key: ValueKey(expenses[index]),
        onDismissed: (direction) => onDismissExpense(expenses[index]),
        child: ExpenseCard(expenseItem: expenses[index]),
      ),
    );
  }
}
