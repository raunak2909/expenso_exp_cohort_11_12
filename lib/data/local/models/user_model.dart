import 'package:expenso_exp_cohort_11_12/data/local/helper/db_helper.dart';

class UserModel {
  int? uid;
  String name;
  String email;
  String pass;
  String mobNo;
  int? createdAt;
  num? bal;

  UserModel({
    this.uid,
    required this.name,
    required this.email,
    required this.mobNo,
    required this.pass,
    this.createdAt,
    this.bal,
  });

  /// fromMap to Model
  factory UserModel.fromMap(Map<String, dynamic> map){
    return UserModel(
        uid: map[DbHelper.col_user_id],
        name: map[DbHelper.col_user_name],
        email: map[DbHelper.col_user_email],
        mobNo: map[DbHelper.col_user_mobile_no],
        pass: map[DbHelper.col_user_password],
        bal: map[DbHelper.col_user_bal],
        createdAt: int.parse(map[DbHelper.col_user_created_at])
    );
  }


  /// from Model toMap
  Map<String, dynamic> toMap(){
    return {
      DbHelper.col_user_name : name,
      DbHelper.col_user_email : email,
      DbHelper.col_user_mobile_no : mobNo,
      DbHelper.col_user_password : pass,
      DbHelper.col_user_bal : 0,
      DbHelper.col_user_created_at : DateTime.now().millisecondsSinceEpoch.toString(),
    };
  }
}

/// expense model
/// notes model
/// todo model
