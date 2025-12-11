import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app_flutter/bloc/user_details/bloc.dart';
import 'package:task_app_flutter/bloc/user_details/event.dart';
import 'package:task_app_flutter/bloc/user_details/state.dart';
import 'package:task_app_flutter/screens/login.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController reEnterPassWordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
      ),
      body: Container(
      padding: .all(12),
      alignment: .center,
      child: BlocListener<User_detailsBloc, User_detailsState>(
        listener: (context, state) {
          if(state is regSuccess){
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute<void>(
                builder: (context) => const LoginScreen(),
              ),
                  (route) => false,
            );
          }
        },
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          spacing: 10,
          children: [
            Column(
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
            // Text("re-enter password"),
            // TextField(controller: reEnterPassWordController,),
            ElevatedButton(onPressed: () {
              if (userNameController.text.isNotEmpty &&
                  passwordController.text.isNotEmpty) {
                BlocProvider.of<User_detailsBloc>(context).add(RegterUserEvent(
                    username: userNameController.text,
                    password: passwordController.text));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Enter Valid user name and password")));
              }
            }, child: Text("Register"))


          ],
        ),
      ),

    ),);
  }
}
