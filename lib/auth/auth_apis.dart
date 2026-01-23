// import 'dart:convert';

// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:http/http.dart' as http;

// class AuthApis {
//   final baseUrl = 'http://10.0.2.2:8081/admin/auth';
//   FlutterSecureStorage storage = const FlutterSecureStorage();
//   final Duration requestTimeoutDuration = const Duration(seconds: 5);

//   roleIsNotSet({required BuildContext context}) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text(
//           "Role is not set please select the role or restart the app",
//         ),
//       ),
//     );
//   }

//   Future<bool> isConnectedToInternet({required BuildContext context}) async {
//     final connectivityResult = await (Connectivity().checkConnectivity());
//     if (connectivityResult.contains(ConnectivityResult.none)) {
//       // No internet connection
//       debugPrint('No internet connection');
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("No internet connection")));
//       return false;
//     } else {
//       // Connected to internet (e.g., Wi-Fi, mobile)
//       debugPrint('Connected to internet');
//       return true;
//     }
//   }

//   void signUp({
//     required String mobile,
//     required String email,
//     required String otp,
//     required Future<Object?> Function() redirectTo,
//     required BuildContext context,
//   }) async {
//     String? role = await storage.read(key: 'role');
//     if (role == null) {
//       roleIsNotSet(context: context);
//     } else {
//       // The body data
//       final Map<String, String> body = {
//         "mobile": mobile,
//         "email": email,
//         "otp": otp,
//         "role": role,
//       };
//       // Encode the body to JSON
//       final jsonBody = json.encode(body);

//       debugPrint("Calling $baseUrl/signup with json encoded body : $jsonBody");

//       if (await isConnectedToInternet(context: context)) {
//         // Make the POST request
//         final http.Response response = await http
//             .post(
//               Uri.parse('$baseUrl/signup'),
//               headers: {'Content-Type': 'application/json'},
//               body: jsonBody,
//             )
//             .timeout(
//               requestTimeoutDuration,
//               onTimeout: () {
//                 return http.Response(
//                   'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
//                   408,
//                 );
//               },
//             );
//         debugPrint(
//           "Response : ${response.statusCode} : ${response.body.toString()}",
//         );
//         helperMethod(
//           response: response,
//           context: context,
//           message: Text(
//             response.statusCode == 200
//                 ? "User Registered"
//                 : response.body.toString(),
//           ),
//         );
//         if (response.statusCode == 200) {
//           storage.write(
//             key: 'accessToken',
//             value: json.decode(response.body)['accessToken'],
//           );
//           storage.write(
//             key: 'expiresIn',
//             value: DateTime.now()
//                 .add(Duration(seconds: json.decode(response.body)['expiresIn']))
//                 .toIso8601String(),
//           );
//           storage.write(
//             key: 'refreshToken',
//             value: json.decode(response.body)['refreshToken'],
//           );
//           // Calling Navigator
//           await redirectTo();
//         }
//       }
//     }
//   }

//   void signIn({
//     required String mobile,
//     required String otp,
//     required Future<Object?> Function() redirectTo,
//     required BuildContext context,
//   }) async {
//     String? role = await storage.read(key: 'role');
//     if (role == null) {
//       roleIsNotSet(context: context);
//     } else {
//       // The body data
//       final Map<String, String> body = {
//         "mobile": mobile,
//         "otp": otp,
//         "role": role,
//       };
//       // Encode the body to JSON
//       final jsonBody = json.encode(body);

//       debugPrint("Calling $baseUrl/signin with json encoded body : $jsonBody");

//       if (await isConnectedToInternet(context: context)) {
//         // Make the POST request
//         final http.Response response = await http
//             .post(
//               Uri.parse('$baseUrl/signin'),
//               headers: {'Content-Type': 'application/json'},
//               body: jsonBody,
//             )
//             .timeout(
//               requestTimeoutDuration,
//               onTimeout: () {
//                 return http.Response(
//                   'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
//                   408,
//                 );
//               },
//             );

//         debugPrint(
//           "Response : ${response.statusCode} : ${response.body.toString()}",
//         );
//         helperMethod(
//           response: response,
//           context: context,
//           message: Text(
//             response.statusCode == 200
//                 ? "Login successful"
//                 : response.body.toString(),
//           ),
//         );
//         if (response.statusCode == 200) {
//           final decodedBody = json.decode(response.body);

//           storage.write(key: 'accessToken', value: decodedBody['accessToken']);
//           storage.write(
//             key: 'expiresIn',
//             value: DateTime.now()
//                 .add(Duration(seconds: decodedBody['expiresIn']))
//                 .toIso8601String(),
//           );
//           storage.write(
//             key: 'refreshToken',
//             value: decodedBody['refreshToken'],
//           );
//           String? accessToken = await storage.read(key: "accessToken");
//           int statusCode = 0;
//           if (accessToken != null) {
//             statusCode = await requestDoctorId(accessToken: accessToken);
//           }
//           if (statusCode != 200) {
//             if ((await storage.read(key: "role"))?.toUpperCase() == "DOCTOR") {
//               Navigator.pushNamedAndRemoveUntil(
//                 context,
//                 "update_doctor_profile",
//                 (Route<dynamic> route) => false,
//               );
//             } else if ((await storage.read(key: "role"))?.toUpperCase() ==
//                 "INSTRUCTOR") {
//               Navigator.pushNamedAndRemoveUntil(
//                 context,
//                 "update_yoga_profile",
//                 (Route<dynamic> route) => false,
//               );
//             }
//           } else {
//             // Calling Navigator
//             await redirectTo();
//           }
//         }
//       }
//     }
//   }

//   void requestOTP({
//     required String mobile,
//     required String purpose,
//     required Future<Object?> Function() redirectTo,
//     required BuildContext context,
//   }) async {
//     String? role = await storage.read(key: 'role');
//     if (role == null) {
//       roleIsNotSet(context: context);
//     } else {
//       // The body data
//       final Map<String, String> body = {
//         "mobile": mobile,
//         "purpose": purpose,
//         "role": role,
//       };
//       // Encode the body to JSON
//       final jsonBody = json.encode(body);

//       debugPrint(
//         "Calling $baseUrl/request-otp with json encoded body : $jsonBody",
//       );

//       if (await isConnectedToInternet(context: context)) {
//         // Make the POST request
//         final http.Response response = await http
//             .post(
//               Uri.parse('$baseUrl/request-otp'),
//               headers: {'Content-Type': 'application/json'},
//               body: jsonBody,
//             )
//             .timeout(
//               requestTimeoutDuration,
//               onTimeout: () {
//                 return http.Response(
//                   'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
//                   408,
//                 );
//               },
//             );
//         debugPrint(
//           "Response : ${response.statusCode} : ${response.body.toString()}",
//         );

//         helperMethod(
//           response: response,
//           context: context,
//           message: Text(response.body.toString()),
//         );
//         if (response.statusCode == 200) {
//           // Calling Navigator
//           await redirectTo();
//         }
//       }
//     }
//   }

//   Future<int> getNewAccessToken({required BuildContext context}) async {
//     String? refreshToken = await storage.read(key: 'refreshToken');
//     if (refreshToken != null) {
//       // The body data
//       final Map<String, String> body = {"refreshToken": refreshToken};
//       // Encode the body to JSON
//       final jsonBody = json.encode(body);

//       debugPrint("Calling $baseUrl/refresh with json encoded body : $jsonBody");

//       if (await isConnectedToInternet(context: context)) {
//         // Make the POST request
//         final http.Response response = await http
//             .post(
//               Uri.parse('$baseUrl/refresh'),
//               headers: {'Content-Type': 'application/json'},
//               body: jsonBody,
//             )
//             .timeout(
//               requestTimeoutDuration,
//               onTimeout: () {
//                 return http.Response(
//                   'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
//                   408,
//                 );
//               },
//             );
//         debugPrint(
//           "Response : ${response.statusCode} : ${response.body.toString()}",
//         );
//         helperMethod(
//           response: response,
//           context: context,
//           message: Text(
//             response.statusCode == 200
//                 ? "Got new access token"
//                 : response.body.toString(),
//           ),
//         );
//         if (response.statusCode == 200) {
//           storage.write(
//             key: 'accessToken',
//             value: json.decode(response.body)['accessToken'],
//           );
//           storage.write(
//             key: 'expiresIn',
//             value: DateTime.now()
//                 .add(Duration(seconds: json.decode(response.body)['expiresIn']))
//                 .toIso8601String(),
//           );
//           storage.write(
//             key: 'refreshToken',
//             value: json.decode(response.body)['refreshToken'],
//           );
//         } else if (response.statusCode == 400) {
//           storage.deleteAll();
//           Navigator.pushNamed(context, "/");
//         }
//         return response.statusCode;
//       }
//     }
//     return 500;
//   }

//   helperMethod({
//     required http.Response response,
//     required BuildContext context,
//     required Widget message,
//   }) {
//     if (response.statusCode == 200) {
//       // Calling Navigator
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: message,
//           backgroundColor: Colors.green[200],
//           duration: Duration(seconds: 2),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: message, backgroundColor: Colors.red[300]),
//       );
//     }
//   }

//   Future<int> requestDoctorId({required String accessToken}) async {
//     final http.Response drIdResponse = await http
//         .get(
//           Uri.parse(
//             '${baseUrl.substring(0, (baseUrl.length - 5))}/user/get_id',
//           ),
//           headers: {
//             'Content-Type': 'application/json',
//             'Authorization': 'Bearer $accessToken',
//           },
//         )
//         .timeout(
//           requestTimeoutDuration,
//           onTimeout: () {
//             return http.Response(
//               'Request timed out after ${requestTimeoutDuration.inSeconds} seconds',
//               408,
//             );
//           },
//         );

//     print(
//       "auth apis for dr id : ${drIdResponse.statusCode} ${drIdResponse.body}",
//     );
//     if (drIdResponse.statusCode == 200) {
//       storage.write(key: "doctorId", value: drIdResponse.body);
//     }
//     return drIdResponse.statusCode;
//   }
// }
