import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expenseItem});

  final Expense expenseItem;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 7,
          children: [
            Text(expenseItem.title),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("\$${expenseItem.amount.toStringAsFixed(2)}"),
               Row(spacing: 3,
                    children: [
                      Icon(categoryIcons[expenseItem.category]),
                      Text(expenseItem.formatedDate),
                    ],
                  ),
                
              ],
            ),
          ],
        ),
      ),
    );
  }
}
