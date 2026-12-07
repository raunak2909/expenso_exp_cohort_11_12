import 'dart:math';

import 'package:expenso_exp_cohort_11_12/data/local/models/expense_model.dart';
import 'package:expenso_exp_cohort_11_12/data/local/models/filtered_exp_model.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_constants.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_bloc.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_event.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeNavPage extends StatelessWidget {

  List<String> mFilters = ["Date-wise", "Month-wise", "Year-wise", "Cat-wise"];
  int selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /*StatefulBuilder(
              builder: (context, ss) {
                return DropdownButton(
                  value: selectedFilter,
                    items: List.generate(mFilters.length, (index){
                  return DropdownMenuItem(
                      value: index,
                      child: Text(mFilters[index]));
                }), onChanged: (value){
                  context.read<ExpenseBloc>().add(FetchInitialExpenseEvent(filterFlag: value ?? 0));
                  selectedFilter = value ?? 0;
                  ss((){});
                });
              }
            ),*/
            StatefulBuilder(
                builder: (context, ss) {
                  return DropdownMenu(
                    initialSelection: selectedFilter,
                      dropdownMenuEntries: List.generate(mFilters.length, (index){
                        return DropdownMenuEntry(
                          label: mFilters[index],
                            value: index);
                      }), onSelected: (value){
                    context.read<ExpenseBloc>().add(FetchInitialExpenseEvent(filterFlag: value ?? 0));
                    selectedFilter = value ?? 0;
                    ss((){});
                  });
                }
            ),
            ///DropdownMenu(dropdownMenuEntries: dropdownMenuEntries)
            Expanded(
              child: BlocBuilder<ExpenseBloc, ExpenseState>(builder: (context, state){
        
                if(state is ExpenseLoadingState){
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
        
                if(state is ExpenseErrorState){
                  return Center(
                    child: Text(state.errorMsg),
                  );
                }
        
                if(state is ExpenseLoadedState){
        
                  List<FilteredExpModel> mFilterExp = state.filterExp;
        
                  return mFilterExp.isNotEmpty ? Padding(
                    padding: const EdgeInsets.all(11.0),
                    child: ListView.builder(
                      itemCount: mFilterExp.length,
                        itemBuilder: (context, index){
                          return Container(
                            padding: EdgeInsets.all(11),
                            margin: EdgeInsets.only(bottom: 11),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(11),
                              border: Border.all(
                                color: Colors.deepPurple.shade200
                              )
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(mFilterExp[index].title, style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold
                                    ),),
                                    Text("₹${mFilterExp[index].bal}", style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold
                                    ),),
                                  ],
                                ),
                                Divider(),
                                ListView.builder(
                                  shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: mFilterExp[index].allExp.length,
                                    itemBuilder: (context, childIndex){
                                      var mExp = mFilterExp[index].allExp;
        
                                      String imgPath = AppConstants.mExpType.firstWhere((e){
                                        return e["id"] == mExp[childIndex].expense_categoryId.toString();
                                      })["imgPath"];
                                      return ListTile(
                                        leading: Container(
                                          padding: EdgeInsets.all(11),
                                          width: 50,
                                          height: 50,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(11),
                                            color: Colors.primaries[Random().nextInt(Colors.primaries.length)].shade100,
                                          ),
                                          child: Center(
                                            child: Image.asset(imgPath),
                                          ),
                                        ),
                                        title: Text(mExp[childIndex].expense_title),
                                        subtitle: Text(mExp[childIndex].expense_desc),
                                        trailing: Text("₹${mExp[childIndex].expense_amount}"),
                                      );
                                    })
                              ],
                            ),
                          );
                    }),
                  ) : Center(
                    child: Text("No Expenses Yet!!"),
                  );
        
        
                  /*return mExp.isNotEmpty ? ListView.builder(
                    itemCount: mExp.length,
                      itemBuilder: (context, index){
                    return ListTile(
                      title: Text(mExp[index].expense_title),
                      subtitle: Text(mExp[index].expense_desc),
                      trailing: Text("₹${mExp[index].expense_amount}"),
                    );
                  }) : Center(
                    child: Text("No Expense Yet!!"),
                  );*/
                }
        
        
        
                return Container();
              }),
            ),
          ],
        ),
      )
    );
  }
}
