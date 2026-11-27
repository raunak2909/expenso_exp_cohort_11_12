import 'package:expenso_exp_cohort_11_12/data/local/helper/db_helper.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/bloc/user_event.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState>{
  DbHelper dbHelper;
  UserBloc({required this.dbHelper}) : super(UserInitialState()){

    on<UserSignUpEvent>((event, emit) async {

      emit(UserLoadingState());

      int value = await dbHelper.createUser(newUser: event.user);

      if(value==1){
        emit(UserSuccessState());
      } else if (value==2){
        emit(UserFailureState(failureMsg: "User already exists!!"));
      } else {
        emit(UserFailureState(failureMsg: "Something went wrong!!"));
      }

    });

    on<UserLoginEvent>((event, emit){

    });

  }
}