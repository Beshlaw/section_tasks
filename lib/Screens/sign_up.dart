import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:learning/providers/counter_provider.dart';
// import 'package:provider/provider.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});
  static const String routeName = '/sign_up';
  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool visibility = true;
  TextEditingController usernameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                tr("register"),
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: 48),
              TextFormField(
                controller: usernameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return tr("please enter a valid full name");
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: tr("full_name"),
                  labelText: tr("full_name"),
                ),
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return tr("please enter email");
                  }
                  final emailPattern = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                  if (!emailPattern.hasMatch(value)) {
                    return tr("please enter a valid email");
                  }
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
                  if (value == null || value.isEmpty) {
                    return tr("please enter a password");
                  }
                  if (value.length < 6) {
                    return tr("password must be at least 6 characters");
                  }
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
                      visibility ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                  hintText: tr("password"),
                  labelText: tr("password"),
                ),
              ),
              SizedBox(height: 16),

              // Consumer<CounterProvider>(
              //   builder: (context, value, child) => Padding(
              //     padding: const EdgeInsets.symmetric(horizontal: 8.0),
              //     child: Row(
              //       children: [
              //         Text(
              //           'Age: ${value.count}',
              //           style: TextStyle(
              //             fontSize: 16,
              //             fontWeight: FontWeight.bold,
              //           ),
              //         ),
              //         SizedBox(width: 16),
              //         Expanded(
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.end,
              //             children: [
              //               InkWell(
              //                 onTap: () {
              //                   value.increment();
              //                 },
              //                 child: Container(
              //                   decoration: BoxDecoration(
              //                     borderRadius: BorderRadius.circular(4),
              //                     color: Colors.blue,
              //                   ),
              //                   width: 24,
              //                   height: 24,
              //                   child: Center(
              //                     child: Icon(Icons.add, color: Colors.white),
              //                   ),
              //                 ),
              //               ),
              //               SizedBox(width: 4),

              //               InkWell(
              //                 onTap: () {
              //                   value.decrement();
              //                 },
              //                 child: Container(
              //                   decoration: BoxDecoration(
              //                     borderRadius: BorderRadius.circular(4),
              //                     color: Colors.blue,
              //                   ),
              //                   width: 24,
              //                   height: 24,
              //                   child: Center(
              //                     child: Icon(
              //                       Icons.remove,
              //                       color: Colors.white,
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ],
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              SizedBox(height: 16),
              SizedBox(
                height: 54,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(tr("registering..."))),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(tr("please fix the errors"))),
                      );
                    }
                  },
                  child: Text(tr("register")),
                ),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(tr("already have an account?")),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, '/log_in');
                    },

                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Text(
                        tr("login"),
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
      ),
    );
  }
}
