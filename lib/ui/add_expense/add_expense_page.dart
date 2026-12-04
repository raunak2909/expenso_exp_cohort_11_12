import 'package:expenso_exp_cohort_11_12/data/local/models/expense_model.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_constants.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_bloc.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AddExpensePage extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController amtController = TextEditingController();

  int selectedTypeValue = 0;
  List<String> mExpType = ["Debit", "Credit"];
  DateTime? selectedDate = DateTime.now();
  DateFormat df = DateFormat.yMMMEd();
  int selectedCatIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Expense")),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Title",
                hintText: "Enter your title here..",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            SizedBox(height: 11),
            TextField(
              controller: descController,
              decoration: InputDecoration(
                labelText: "Description",
                hintText: "Enter your description here..",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            SizedBox(height: 11),
            TextField(
              controller: amtController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Amount",
                hintText: "Enter your amount here..",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            SizedBox(height: 11),

            /// transaction type selection
            StatefulBuilder(
              builder: (context, ss) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(mExpType.length, (index) {
                    return RadioMenuButton(
                      value: index,
                      groupValue: selectedTypeValue,
                      onChanged: (value) {
                        selectedTypeValue = value ?? 0;
                        ss(() {});
                      },
                      child: Text(mExpType[index]),
                    );
                  }),
                );
              },
            ),
            SizedBox(height: 11),

            /// date selection
            StatefulBuilder(
              builder: (context, ss) {
                return InkWell(
                  onTap: () async {
                    var userSelectedDate = await showDatePicker(
                      initialDate: selectedDate ?? DateTime.now(),
                      context: context,
                      firstDate: DateTime.now().subtract(Duration(days: 731)),
                      lastDate: DateTime.now(),
                    );

                    if (userSelectedDate != null) {
                      selectedDate = userSelectedDate;
                    }

                    ss(() {});
                  },
                  child: Container(
                    width: double.infinity,
                    height: 53,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(df.format(selectedDate ?? DateTime.now())),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 11),

            /// category selection
            StatefulBuilder(
              builder: (context, ss) {
                return InkWell(
                  onTap: () async {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Padding(
                          padding: const EdgeInsets.all(11.0),
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                  mainAxisSpacing: 5,
                                  crossAxisSpacing: 5,
                                  childAspectRatio: 7 / 8,
                                ),
                            itemCount: AppConstants.mExpType.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  selectedCatIndex = index;
                                  Navigator.pop(context);
                                  ss(() {});
                                },
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      AppConstants.mExpType[index]["imgPath"],
                                      width: 40,
                                      height: 40,
                                    ),
                                    SizedBox(height: 5),
                                    Text(AppConstants.mExpType[index]["title"]),
                                  ],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 53,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: selectedCatIndex >= 0
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${AppConstants.mExpType[selectedCatIndex]["title"]} - ",
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(
                                    AppConstants
                                        .mExpType[selectedCatIndex]["imgPath"],
                                  ),
                                ),
                              ],
                            )
                          : Text("Choose Category"),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 11),
            ElevatedButton(
              onPressed: () {
                if (selectedCatIndex >= 0) {
                  /// add expense
                  context.read<ExpenseBloc>().add(
                    AddExpenseEvent(
                      mExp: ExpenseModel(
                        expense_title: titleController.text,
                        expense_desc: descController.text,
                        expense_categoryId: int.parse(AppConstants.mExpType[selectedCatIndex]["id"]),
                        expense_amount: num.parse(amtController.text),
                        expense_type: selectedTypeValue,
                        expense_createdAt: (selectedDate ?? DateTime.now()).millisecondsSinceEpoch,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please choose a Category")),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 53),
                maximumSize: Size(double.infinity, 53),
                backgroundColor: AppConstants.primary_color,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
              ),
              child: Text("Add Expense"),
            ),
          ],
        ),
      ),
    );
  }
}
