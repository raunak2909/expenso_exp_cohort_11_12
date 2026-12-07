import 'package:expenso_exp_cohort_11_12/data/local/helper/db_helper.dart';
import 'package:expenso_exp_cohort_11_12/data/local/models/expense_model.dart';
import 'package:expenso_exp_cohort_11_12/data/local/models/filtered_exp_model.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_constants.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_event.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  DbHelper dbHelper;


  ExpenseBloc({required this.dbHelper}) : super(ExpenseInitialState()) {
    on<AddExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());
      bool isAdded = await dbHelper.addExpense(newExp: event.mExp);
      if (isAdded) {
        List<ExpenseModel> mExp = await dbHelper.fetchAllExpense();
        emit(ExpenseLoadedState(filterExp: filterExpenses(mExp, 0)));
      } else {
        emit(ExpenseErrorState(errorMsg: "Something went wrong!!"));
      }
    });

    on<FetchInitialExpenseEvent>((event, emit) async {
      /// after opening the app
      List<ExpenseModel> allExp = await dbHelper.fetchAllExpense();
      emit(ExpenseLoadedState(filterExp: filterExpenses(allExp, event.filterFlag)));
    });
  }

  List<FilteredExpModel> filterExpenses(List<ExpenseModel> mExp, int flag) {
    List<FilteredExpModel> mFilterExp = [];

    if(flag<3){
      /// get the unique date - date wise, month wise, year wise - 0,1,2
      DateFormat df = DateFormat.yMMMEd();

      if(flag==1){
        df = DateFormat.yMMMM();
      } else if(flag==2){
        df = DateFormat.y();
      }

      List<String> uniqueDates = [];

      for (ExpenseModel eachExp in mExp) {
        String eachDate = df.format(
          DateTime.fromMillisecondsSinceEpoch(eachExp.expense_createdAt),
        );

        if(!uniqueDates.contains(eachDate)){
          uniqueDates.add(eachDate);
        }

      }

      for(String eachDate in uniqueDates){
        String eachTitle = eachDate;
        num bal = 0;
        List<ExpenseModel> eachDateExp = [];

        for(ExpenseModel eachExp in mExp){
          String expDate = df.format(
            DateTime.fromMillisecondsSinceEpoch(eachExp.expense_createdAt),
          );

          if(eachDate==expDate){
            eachDateExp.add(eachExp);

            if(eachExp.expense_type==0){
              //debit
              bal -= eachExp.expense_amount;
            } else {
              //credit
              bal += eachExp.expense_amount;
            }
          }
        }

        mFilterExp.add(FilteredExpModel(
            title: eachTitle,
            bal: bal,
            allExp: eachDateExp));
      }

    } else {
      /// cat wise
      for (Map<String, dynamic> eachCat in AppConstants.mExpType){
        String title = eachCat["title"];
        num bal = 0;
        List<ExpenseModel> eachCatExp = [];

        for(ExpenseModel eachExp in mExp){

          if(int.parse(eachCat["id"])==eachExp.expense_categoryId){
            eachCatExp.add(eachExp);

            if(eachExp.expense_type==0){
              //debit
              bal -= eachExp.expense_amount;
            } else {
              //credit
              bal += eachExp.expense_amount;
            }
          }

        }

        if(eachCatExp.isNotEmpty){
          mFilterExp.add(FilteredExpModel(title: title, bal: bal, allExp: eachCatExp));
        }

      }
    }

    return mFilterExp;
  }

  /// month wise - done
  /// year wise - done
  /// cat wise -
}
