import 'package:expenso_exp_cohort_11_12/data/local/models/expense_model.dart';

abstract class ExpenseEvent{}

class AddExpenseEvent extends ExpenseEvent{
  ExpenseModel mExp;
  AddExpenseEvent({required this.mExp});
}

class FetchInitialExpenseEvent extends ExpenseEvent{}