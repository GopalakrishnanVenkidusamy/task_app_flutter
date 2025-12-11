import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app_flutter/bloc/user_details/bloc.dart';
import 'package:task_app_flutter/bloc/user_details/event.dart';
import 'package:task_app_flutter/bloc/user_details/state.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<User_detailsBloc>(context).add(GetUserNameEvent());
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
      ),
      body: Container(
        alignment: .center,
        padding: .all(12),
        child: BlocBuilder <User_detailsBloc,User_detailsState>(
          builder: (BuildContext context, state){
            print("state $state");

               if(state is username) {
                 return Text("Welcome ${state.userName}");
               }
               return CircularProgressIndicator();
         }
        ),
      ),
    );
  }
}
