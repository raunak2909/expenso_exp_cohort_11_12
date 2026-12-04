import 'package:expenso_exp_cohort_11_12/data/local/models/expense_model.dart';
import 'package:expenso_exp_cohort_11_12/data/local/models/filtered_exp_model.dart';

abstract class ExpenseState {}

class ExpenseInitialState extends ExpenseState{}
class ExpenseLoadingState extends ExpenseState{}
class ExpenseLoadedState extends ExpenseState{
  List<FilteredExpModel> filterExp;
  ExpenseLoadedState({required this.filterExp});
}
class ExpenseErrorState extends ExpenseState{
  String errorMsg;
  ExpenseErrorState({required this.errorMsg});
}
