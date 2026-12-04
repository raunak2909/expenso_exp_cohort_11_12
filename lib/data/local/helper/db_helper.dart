import 'dart:io';

import 'package:expenso_exp_cohort_11_12/data/local/helper/pref_helper.dart';
import 'package:expenso_exp_cohort_11_12/data/local/models/user_model.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_constants.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../models/expense_model.dart';

class DbHelper {
  DbHelper._();

  static DbHelper getInstance() => DbHelper._();

  Database? mDB;

  static const String dbName = "expenseDB.db";

  static const String table_expense = "expense";
  static const String table_user = "user";

  static const String col_expense_id = "e_id";
  static const String col_expense_title = "e_title";
  static const String col_expense_desc = "e_desc";
  static const String col_expense_created_at = "e_created_at";
  static const String col_expense_amount = "e_amount";
  static const String col_expense_cat_id = "e_cat_id";
  static const String col_expense_type = "e_type";

  /// 1-> credit, 0-> debit

  static const String col_user_id = "u_id";
  static const String col_user_name = "u_name";
  static const String col_user_email = "u_email";
  static const String col_user_mobile_no = "u_mob_no";
  static const String col_user_password = "u_pass";
  static const String col_user_created_at = "u_created_at";
  static const String col_user_bal = "u_bal";

  Future<Database> initDB() async {
    mDB ??= await openDb();
    return mDB!;
  }

  Future<Database> openDb() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, dbName);
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        /// create table for expense and user
        await db.execute(""" 
      create table $table_user 
      ( $col_user_id integer primary key autoincrement,
        $col_user_name text not null,
        $col_user_email text not null,
        $col_user_mobile_no text not null,
        $col_user_password text not null,
        $col_user_created_at text not null,
        $col_user_bal text not null )
      """);

        await db.execute(""" 
      create table $table_expense 
      ( $col_expense_id integer primary key autoincrement,
        $col_user_id integer,
        $col_expense_title text not null,
        $col_expense_desc text not null,
        $col_expense_amount real not null,
        $col_expense_created_at text not null,
        $col_expense_cat_id integer not null,
        $col_expense_type integer not null
        )
      """);
      },
    );
  }

  ///events
  ///createUser
  ///1-> user created, 2-> email already exists, 3-> some error occurred
  Future<int> createUser({required UserModel newUser}) async {
    var db = await initDB();

    if (await checkIfEmailAlreadyExists(email: newUser.email)) {
      return 2;
    } else {
      int rowsEffected = await db.insert(table_user, newUser.toMap());
      if (rowsEffected > 0) {
        List<Map<String, dynamic>> data = await db.query(
          table_user,
          where: "$col_user_email = ? and $col_user_password = ?",
          whereArgs: [newUser.email, newUser.pass],
        );
        /*SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setInt(AppConstants.pref_user_id_key, data[0][col_user_id]);
        */
        PrefHelper.storeUserId(data[0][col_user_id]);
        print("uid : ${data[0][col_user_id]}");

        return 1;
      } else {
        return 3;
      }
    }
  }

  /// check for invalid username or incorrect password
  /// if true -> authentication successful, if false-> Invalid credentials
  Future<bool> authenticateUser({
    required String email,
    required String pass,
  }) async {
    var db = await initDB();
    List<Map<String, dynamic>> data = await db.query(
      table_user,
      where: "$col_user_email = ? and $col_user_password = ?",
      whereArgs: [email, pass],
    );

    if (data.isNotEmpty) {
      /// shared prefs
    }

    return data.isNotEmpty;
  }

  Future<bool> checkIfEmailAlreadyExists({required String email}) async {
    var db = await initDB();

    List<Map<String, dynamic>> data = await db.query(
      table_user,
      where: "$col_user_email = ?",
      whereArgs: [email],
    );

    return data.isNotEmpty;
  }

  ///add expense
  Future<bool> addExpense({required ExpenseModel newExp}) async {
    var db = await initDB();

    int uid = PrefHelper.fetchUserId();
    newExp.userId = uid;

    int rowsEffected = await db.insert(table_expense, newExp.toMap());
    return rowsEffected > 0;
  }

  ///fetch expense
  Future<List<ExpenseModel>> fetchAllExpense() async {
    int uid = PrefHelper.fetchUserId();
    var db = await initDB();
    List<Map<String, dynamic>> data = await db.query(
      table_expense,
      where: "$col_user_id = ?",
      whereArgs: ["$uid"],
    );

    List<ExpenseModel> mExp = [];

    /*for(int i = 0; i<=data.length-1; i++){
      mExp.add(ExpenseModel.fromMap(data[i]));
    }*/

    for(Map<String, dynamic> eachExp in data){
      mExp.add(ExpenseModel.fromMap(eachExp));
    }

    return mExp;
  }
}
