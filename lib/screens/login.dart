import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app_flutter/bloc/user_details/event.dart';
import 'package:task_app_flutter/screens/dashboard.dart';
import 'package:task_app_flutter/screens/register.dart';

import '../bloc/user_details/bloc.dart';
import '../bloc/user_details/state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body: Container(
      padding: .all(12),
      alignment: .center,
      child: BlocListener<User_detailsBloc, User_detailsState>(
        listener: (context, state) {
          if(state is loginSuccess) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => const DashboardScreen(),
              ),
            );
          }

          if(state is loginFailed) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Failed")));
          }
          // TODO: implement listener}
        },
        child: Column(
          spacing: 10,
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .start,
              children: [
                Text("User Name"),
                TextField(controller: userNameController,),
                SizedBox(height: 20,),
                Text("password"),
                TextField(controller: passwordController,),
              ],
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: () {
              if (userNameController.text.isNotEmpty &&
                  passwordController.text.isNotEmpty) {
                BlocProvider.of<User_detailsBloc>(context).add(LoginUserEvent(
                    username: userNameController.text,
                    password: passwordController.text));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Enter Valid user name and password")));
              }

            }, child: Text("Login")),
            Text("or"),
            InkWell(
                onTap: (){
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const RegisterScreen(),
                    ),
                  );
                },
                child: Text("Register",style: TextStyle(color: Colors.blue),))
          ],
        ),
      ),

    ),);
  }
}
