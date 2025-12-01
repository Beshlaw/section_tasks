import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning/Screens/main_screen.dart';
import 'package:learning/controller/cubit/user_cubit.dart';

// import 'package:learning/providers/counter_provider.dart';
// import 'package:provider/provider.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});
  static const String routeName = '/log_in';
  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  bool visibility = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    // var value = Provider.of<CounterProvider>(context);
    return Scaffold(
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.blue,
      //   foregroundColor: Colors.white,
      //   child: Icon(Icons.language),
      //   onPressed: () {
      //     if (context.locale.toString() == 'en_US') {
      //       context.setLocale(Locale('ar', 'EG'));
      //     } else if (context.locale.toString() == 'ar_EG') {
      //       context.setLocale(Locale('en', 'US'));
      //     } else {}
      //   },
      // ),
      body: BlocConsumer<UserCubit, UserState>(
        listener: (context, state) {
          if (state is UserLoaded) {
            Navigator.pushReplacementNamed(context, MainScreen.routeName);
          }
        },
        builder: (context, state) {
          if (state is UserInitial) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      tr("login"),
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 48),
                    TextFormField(
                      controller: emailController,
                      validator: (value) {
                        // if (value == null || value.isEmpty) {
                        //   return tr("please enter email");
                        // }
                        // final emailPattern = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                        // if (!emailPattern.hasMatch(value)) {
                        //   return tr("please enter a valid email");
                        // }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: tr("email"),
                        labelText: tr("email"),
                      ),
                    ),
                    SizedBox(height: 8),
                    TextFormField(
                      validator: (value) {
                        // if (value == null || value.isEmpty) {
                        //   return tr("please enter a password");
                        // }
                        // if (value.length < 6) {
                        //   return tr("password must be at least 6 characters");
                        // }
                        return null;
                      },
                      controller: passwordController,
                      obscureText: visibility,
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              visibility = !visibility;
                            });
                          },
                          icon: Icon(
                            visibility
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                        hintText: tr("password"),
                        labelText: tr("password"),
                      ),
                    ),
                    SizedBox(height: 16),
                    SizedBox(
                      height: 54,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(tr("logging in..."))),
                            );
                            context.read<UserCubit>().login(
                              emailController.text,
                              passwordController.text,
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(tr("please fix the errors")),
                              ),
                            );
                          }
                        },
                        child: Text(tr("login")),
                      ),
                    ),
                    SizedBox(height: 8),
                    SizedBox(
                      height: 54,
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                        ),
                        onPressed: () {},
                        child: Text(tr("login As Guest")),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(tr("dont have an account?")),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, '/sign_up');
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Text(
                              tr("register"),
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
