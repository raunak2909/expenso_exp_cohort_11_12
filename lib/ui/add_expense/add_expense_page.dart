import 'package:expenso_exp_cohort_11_12/domain/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddExpensePage extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController amtController = TextEditingController();

  int selectedTypeValue = 0;
  List<String> mExpType = ["Debit", "Credit"];
  DateTime? selectedDate = DateTime.now();
  DateFormat df = DateFormat.yMMMEd();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Expense"),
      ),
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
                  borderRadius: BorderRadius.circular(16)
                )
              ),
            ),
            SizedBox(
              height: 11,
            ),
            TextField(
              controller: descController,
              decoration: InputDecoration(
                  labelText: "Description",
                  hintText: "Enter your description here..",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16)
                  )
              ),
            ),
            SizedBox(
              height: 11,
            ),
            TextField(
              controller: amtController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText: "Amount",
                  hintText: "Enter your amount here..",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16)
                  )
              ),
            ),
            SizedBox(
              height: 11,
            ),
            /// transaction type selection
            StatefulBuilder(
              builder: (context, ss) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(mExpType.length, (index){
                    return RadioMenuButton(
                      value: index,
                      groupValue: selectedTypeValue,
                      onChanged: (value){
                        selectedTypeValue = value ?? 0;
                        ss((){});
                      },
                      child: Text(mExpType[index]),
                    );
                  })
                );
              }
            ),
            SizedBox(
              height: 11,
            ),
            /// date selection
            StatefulBuilder(
              builder: (context, ss) {
                return InkWell(
                  onTap: () async {
                    selectedDate = await showDatePicker(
                        context: context,
                        firstDate: DateTime.now().subtract(Duration(days: 731)),
                        lastDate: DateTime.now());
                    ss((){});
                  },
                  child: Container(
                    width: double.infinity,
                    height: 53,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey
                      ),
                      borderRadius: BorderRadius.circular(16)
                    ),
                    child: Center(
                      child: Text(df.format(selectedDate ?? DateTime.now())),
                    ),
                  ),
                );
              }
            ),
            SizedBox(
              height: 11,
            ),
            /// category selection
            ElevatedButton(onPressed: (){}, 
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 53),
                  maximumSize: Size(double.infinity, 53),
                  backgroundColor: AppConstants.primary_color,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16)
                  )
                ),
                child: Text("Add Expense"))
          ],
        ),
      ),
    );
  }
}
