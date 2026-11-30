import 'package:expenso_exp_cohort_11_12/domain/constants/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefHelper {

  PrefHelper._();

  static late SharedPreferences? prefs;

  static Future<void> initPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  static void storeUserId(int uid){
    prefs!.setInt(AppConstants.pref_user_id_key, uid);
  }

  static int fetchUserId(){
    return prefs!.getInt(AppConstants.pref_user_id_key) ?? 0;
  }

  /// funcs relate to store or fetch anything from prefs here

}