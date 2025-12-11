import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:task_app_flutter/services/local_stroage.dart';

import 'event.dart';
import 'state.dart';

class User_detailsBloc extends Bloc<User_detailsEvent, User_detailsState> {
  User_detailsBloc() : super(Initial()) {
    on<RegterUserEvent>(registerUser);
    on<GetUserNameEvent>(getUserNameEvent);
    on<LoginUserEvent>(loginUserEvent);
  }

  FutureOr<void> registerUser(RegterUserEvent event, Emitter<User_detailsState> emit) {
    LocalStroage localStroage = LocalStroage();
    localStroage.setDate(userName: event.username, password: event.password);
    emit(regSuccess());
  }

  Future<void> getUserNameEvent(GetUserNameEvent event, Emitter<User_detailsState> emit) async {
    LocalStroage localStroage = LocalStroage();
    String? uname =  await localStroage.getUserName();
    print("uname $uname");
    emit(username(userName: uname??""));
  }

  Future<void> loginUserEvent(LoginUserEvent event, Emitter<User_detailsState> emit) async {
    LocalStroage localStroage = LocalStroage();
    localStroage.setDate(userName: event.username, password: event.password);
    String? uname =  await localStroage.getUserName();
    String? uPassword =  await localStroage.getPassword();
    if(uname ==  event.username && uPassword == event.password) {
      emit(loginSuccess());
    } else {
      emit(loginFailed());
    }
  }
}
