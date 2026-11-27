import 'package:expenso_exp_cohort_11_12/data/local/models/user_model.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_routes.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/bloc/user_bloc.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/bloc/user_event.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPage extends StatelessWidget {
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  bool isPassVisible = false;
  bool isConfirmPassVisible = false;

  bool isLoading = false;

  GlobalKey<FormState> mKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Form(
            key: mKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome, Guest!",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 11),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name!!";
                    } else {
                      return null;

                      /// no error msg
                    }
                  },
                  controller: nameController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.account_circle_outlined),
                    labelText: "Name",
                    hintText: "Enter your name here..",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
                SizedBox(height: 11),
                TextFormField(
                  validator: (value) {
                    /// ------@----.---
                    final emailRegex = RegExp(
                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                    );
                    if (value == null || value.isEmpty) {
                      return "Please enter your email!!";
                    } else if (!emailRegex.hasMatch(value)) {
                      return "Please enter a valid email address!!";
                    } else {
                      return null;

                      /// no error msg
                    }
                  },
                  controller: emailController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email_outlined),
                    labelText: "Email",
                    hintText: "Enter your email here..",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
                SizedBox(height: 11),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your mobile no!!";
                    } else if (value.length != 10) {
                      return "Please enter a valid mobile no of 10 digits!!";
                    } else {
                      return null;

                      /// no error msg
                    }
                  },
                  controller: mobileNoController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.call),
                    labelText: "Mobile No",
                    hintText: "Enter your mobile no here..",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
                SizedBox(height: 11),
                StatefulBuilder(
                  builder: (context, ss) {
                    return TextFormField(
                      validator: (value) {
                        final RegExp passwordRegex = RegExp(
                          r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~^%()_+\-=\[\]{};:"\\|,.<>\/?]).{8,}$',
                        );
                        if (value == null || value.isEmpty) {
                          return "Please enter your password!!";
                        } else if (!passwordRegex.hasMatch(value)) {
                          return "Please choose a strong password which contains,\nat-least 1 capital letter,\nat-least one small letter,\nat-least one special char,\nat-least 1 digit and\nshould be at-least 8 chars long!!";
                        } else {
                          return null;

                          /// no error msg
                        }
                      },
                      controller: passController,
                      obscureText: !isPassVisible,

                      ///nvfknvf
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.password),
                        suffixIcon: InkWell(
                          onTap: () {
                            isPassVisible = !isPassVisible;
                            ss(() {});
                          },
                          child: isPassVisible
                              ? Icon(Icons.visibility_off_outlined)
                              : Icon(Icons.visibility_outlined),
                        ),
                        labelText: "Password",
                        hintText: "Enter your password here..",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 11),
                StatefulBuilder(
                  builder: (context, ss) {
                    return TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please re-enter your password!!";
                        } else if (passController.text != value) {
                          return "Password does not match!!";
                        } else {
                          return null;

                          /// no error msg
                        }
                      },
                      controller: confirmPassController,
                      obscureText: !isConfirmPassVisible,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.password),
                        suffixIcon: InkWell(
                          onTap: () {
                            isConfirmPassVisible = !isConfirmPassVisible;
                            ss(() {});
                          },
                          child: isConfirmPassVisible
                              ? Icon(Icons.visibility_off_outlined)
                              : Icon(Icons.visibility_outlined),
                        ),
                        labelText: "Confirm Password",
                        hintText: "Re-Enter your password here..",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: BlocConsumer<UserBloc, UserState>(
                    listener: (context, state) {

                      if(state is UserLoadingState){
                        isLoading = true;
                      }

                      if (state is UserSuccessState) {
                        isLoading = false;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Welcome, ${nameController.text}"), backgroundColor: Colors.green,),
                        );
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.route_dashboard,
                        );
                      }

                      if (state is UserFailureState) {
                        isLoading = false;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.failureMsg), backgroundColor: Colors.red,),
                        );
                      }
                    },
                    builder: (context, state){
                      return ElevatedButton(
                        onPressed: () {
                          if (mKey.currentState!.validate()) {
                            /// do your task for signup here!!
                            context.read<UserBloc>().add(
                              UserSignUpEvent(
                                user: UserModel(
                                  name: nameController.text,
                                  email: emailController.text,
                                  mobNo: mobileNoController.text,
                                  pass: passController.text,
                                ),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink.shade200,
                          foregroundColor: Colors.white,
                        ),
                        child: isLoading ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                backgroundColor: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 11,
                            ),
                            Text("Creating your account..")
                          ],
                        ) : Text("Create Account"),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
/// login page
/// session maintain
