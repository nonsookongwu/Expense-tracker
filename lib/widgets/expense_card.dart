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
            Text(expenseItem.title, style: Theme.of(context).textTheme.titleMedium,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(currencyFormatter.format(expenseItem.amount), style: Theme.of(context).textTheme.bodyLarge,),
                // Text("\$${expenseItem.amount.toStringAsFixed(2)}"),
               Row(spacing: 3,
                    children: [
                      Icon(categoryIcons[expenseItem.category], color: Theme.of(context).colorScheme.onPrimaryContainer,),
                      Text(expenseItem.formatedDate, style: Theme.of(context).textTheme.bodyMedium,
                    ),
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
