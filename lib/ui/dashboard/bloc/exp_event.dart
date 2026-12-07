import 'package:expenso_exp_cohort_11_12/data/local/models/expense_model.dart';

abstract class ExpenseEvent{}

class AddExpenseEvent extends ExpenseEvent{
  ExpenseModel mExp;
  AddExpenseEvent({required this.mExp});
}

/// 0->Date wise, 1->Month wise, 2->Year wise, 3->Cat wise
class FetchInitialExpenseEvent extends ExpenseEvent{
  int filterFlag;
  FetchInitialExpenseEvent({this.filterFlag=1});
}