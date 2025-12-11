import 'package:shared_preferences/shared_preferences.dart';

class LocalStroage {

 Future<bool> setDate({required String userName,required String password}) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString("user_name", userName);
    preferences.setString("password", password);
     return true;
  }


 Future<String?> getUserName() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
   return  preferences.getString("user_name");
  }

  Future<String?> getPassword() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
   return preferences.getString("password");
  }
}