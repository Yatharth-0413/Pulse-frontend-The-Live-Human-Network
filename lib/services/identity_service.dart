// import 'package:shared_preferences/shared_preferences.dart';

// import '../utils/identity_generator.dart';

// class IdentityService {
//   static const String key = "pulse_username";

//   static Future<String> getUsername() async {
//     final prefs =
//         await SharedPreferences.getInstance();

//     String? username = prefs.getString(key);

//     if (username != null) {
//       return username;
//     }

//     username = IdentityGenerator.generate();

//     await prefs.setString(key, username);

//     return username;
//   }
// }