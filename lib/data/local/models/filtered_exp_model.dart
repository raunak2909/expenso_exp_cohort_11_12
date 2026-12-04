import 'package:expenso_exp_cohort_11_12/data/local/models/expense_model.dart';

class FilteredExpModel {
  String title;
  num bal;
  List<ExpenseModel> allExp;

  FilteredExpModel({
    required this.title,
    required this.bal,
    required this.allExp,
  });
}
