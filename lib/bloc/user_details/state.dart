abstract class User_detailsState {}

class Initial  extends User_detailsState{}
class username extends User_detailsState {
 String userName;
 username({required this.userName});
}
class regSuccess extends User_detailsState{}

class loginSuccess extends User_detailsState{}

class loginFailed extends User_detailsState{}