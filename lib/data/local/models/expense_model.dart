import '../helper/db_helper.dart';

class ExpenseModel {
  int? expenseId;
  int? userId;
  String expense_title;
  String expense_desc;
  int expense_categoryId;
  num expense_amount;
  int expense_type;
  int expense_createdAt;

  ExpenseModel({
    this.expenseId,
    this.userId,
    required this.expense_title,
    required this.expense_desc,
    required this.expense_categoryId,
    required this.expense_amount,
    required this.expense_type,
    required this.expense_createdAt,
  }); //fromMap toModel
  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      expenseId: map[DbHelper.col_expense_id],
      userId: map[DbHelper.col_user_id],
      expense_title: map[DbHelper.col_expense_title],
      expense_desc: map[DbHelper.col_expense_desc],
      expense_categoryId: map[DbHelper.col_expense_cat_id],
      expense_amount: map[DbHelper.col_expense_amount],
      expense_type: map[DbHelper.col_expense_type],
      expense_createdAt: int.parse(map[DbHelper.col_expense_created_at]),
    );
  }
  // fromModel toMap

Map<String, dynamic> toMap() {
  return {
    DbHelper.col_user_id: userId,
    DbHelper.col_expense_title: expense_title,
    DbHelper.col_expense_desc: expense_desc,
    DbHelper.col_expense_cat_id: expense_categoryId,
    DbHelper.col_expense_amount: expense_amount,
    DbHelper.col_expense_type: expense_type,
    DbHelper.col_expense_created_at: expense_createdAt.toString()
  };
}
}
