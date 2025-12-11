abstract class User_detailsEvent {}

class InitEvent extends User_detailsEvent {}

class RegterUserEvent extends User_detailsEvent {
  String username;
  String password;
  RegterUserEvent({required this.username, required this.password});
}
class GetUserNameEvent extends User_detailsEvent {}

class LoginUserEvent extends User_detailsEvent {
  String username;
  String password;
  LoginUserEvent({required this.username, required this.password});
}