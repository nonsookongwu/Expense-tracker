import 'package:expense_tracker/models/expense.dart';

class ExpenseBucket {
  ExpenseBucket({required this.category, required this.expenses});

  final Category category;
  final List<Expense> expenses;

  double get totalExpenses {
    double sum = 0;

    for (var element in expenses) {
      sum += element.amount;
    }
    return sum;

    // final sumOfAmount = expenses.reduce((value, element) => value.amount + element.amount);

    // return sumOfAmount.amount;
  }
}
