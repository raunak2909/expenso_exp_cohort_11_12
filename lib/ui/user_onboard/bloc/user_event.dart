import 'package:expenso_exp_cohort_11_12/data/local/models/user_model.dart';

abstract class UserEvent {}

class UserLoginEvent extends UserEvent {}

class UserSignUpEvent extends UserEvent {
  UserModel user;
  UserSignUpEvent({required this.user});
}
