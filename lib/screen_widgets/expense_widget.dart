import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expense_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

import '../models/expense.dart';

class ExpenseWidget extends StatefulWidget {
  const ExpenseWidget({super.key});

  // final void function ({required title, required amount, required date, required category });

  @override
  State<ExpenseWidget> createState() {
    return _ExpenseWidgetState();
  }
}

class _ExpenseWidgetState extends State<ExpenseWidget> {
  final List<Expense> dummyData = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.subscription,
    ),
  ];

  void createExpense(Expense expense) {
    setState(() {
      dummyData.add(expense);
    });
    // Navigator.pop(context);
  }

  void _deleteExpense(Expense expense) {
    final currentIndex = dummyData.indexOf(expense);
    setState(() {
      dummyData.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${expense.title} expense Deleted"),
        duration: Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: "Undo",
          onPressed: () {
            setState(() {
              dummyData.insert(currentIndex, expense);
            });
          },
        ),
      ),
    );
  }

  void _handleShowModal() {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewExpense(submitForm: createExpense),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center(child: Text("No Expenses yet"));

    if (dummyData.isNotEmpty) {
      mainContent = ExpenseList(
        expenses: dummyData,
        onDismissExpense: _deleteExpense,
      );
    }

    final width = MediaQuery.of(context).size.width;
   

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      appBar: AppBar(
        title: Text("Expense Tracker"),
        actions: [
          IconButton(onPressed: _handleShowModal, icon: Icon(Icons.add)),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Center(
          child: width < 600 ? Column(
            children: [
               Chart(expenses: dummyData),
              Expanded(child: mainContent),
            ],
          ) : Row(
                  children: [
                    Expanded(child: Chart(expenses: dummyData)),
                    Expanded(child: mainContent),
                  ],
                ),
        ),
      ),
    );
  }
}
