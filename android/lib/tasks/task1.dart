// import 'package:flutter/material.dart';
// import 'package:Ads_app/core/extensions/responsive_extension.dart';

// class LoginSc extends StatefulWidget {
//   const LoginSc({super.key});

//   @override
//   State<LoginSc> createState() => _LoginSc();
// }

// class _LoginSc extends State<LoginSc> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20),
//           child: Column(
//             children: [
//               Container(
//                 alignment: Alignment.bottomRight,
//                 child: Image.asset(
//                   'assets/images/erth.png',
//                   height: 24.h(context),
//                   width: 24.w(context),
//                 ),
//               ),
//               SizedBox(height: 35.h(context)),
//               Image.asset(
//                 'assets/images/logo.png',
//                 height: 107.h(context),
//                 width: 102.w(context),
//               ),
//               SizedBox(height: 50.h(context)),

//               Container(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Login to your account',
//                   style: TextStyle(
//                     fontSize: 20.sp(context),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),

//               SizedBox(height: 5.h(context)),

//               SizedBox(width: 20.w(context)),
//               Container(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Welcome back ! Selct a method to login',
//                   style: TextStyle(
//                     fontSize: 16.sp(context),
//                     fontWeight: FontWeight.w200,
//                   ),
//                 ),
//               ),

//               SizedBox(height: 20.h(context)),
//               SizedBox(
//                 height: 44.h(context),
//                 width: 307.w(context),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: const Color.fromARGB(255, 122, 122, 122),
//                       ),
//                     ),

//                     hint: Text(
//                       'Email / Username',
//                       style: TextStyle(fontWeight: FontWeight.w200),
//                     ),
//                     prefixIcon: Image.asset(
//                       'assets/images/blouuser.png',
//                       height: 20.h(context),
//                       width: 20.w(context),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 15.h(context)),
//               SizedBox(
//                 height: 44.h(context),
//                 width: 307.w(context),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: const Color.fromARGB(255, 122, 122, 122),
//                       ),
//                     ),

//                     hint: Text(
//                       'Password',
//                       style: TextStyle(fontWeight: FontWeight.w200),
//                     ),
//                     prefixIcon: Image.asset(
//                       'assets/images/bluelock.png',
//                       height: 20.h(context),
//                       width: 20.w(context),
//                     ),
//                     suffixIcon: Image.asset(
//                       'assets/images/smoleye.png',
//                       height: 20.h(context),
//                       width: 20.w(context),
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 2.h(context)),
//               Container(
//                 alignment: Alignment.bottomRight,
//                 child: Text(
//                   'Forget Password?',
//                   style: TextStyle(
//                     color: Color.fromARGB(255, 1, 127, 177),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20.h(context)),
//               ElevatedButton(
//                 onPressed: () {},
//                 style: ElevatedButton.styleFrom(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(4.r(context)),
//                   ),
//                   fixedSize: Size(307.w(context), 44.h(context)),
//                   backgroundColor: Color.fromARGB(255, 16, 163, 255),
//                 ),
//                 child: Text(
//                   'Sign in',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w900,
//                     color: Color.fromARGB(255, 242, 244, 245),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 39.h(context)),
//               SizedBox(width: 198.2, child: Divider(color: Colors.grey[300])),
//               SizedBox(height: 39.h(context)),
//               Text(
//                 'Or sign in with',
//                 style: TextStyle(
//                   fontSize: 20.sp(context),
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 20.h(context)),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       shape: BeveledRectangleBorder(
//                         borderRadius: BorderRadius.circular(3),
//                       ),
//                       fixedSize: Size(65.w(context), 45.h(context)),
//                     ),
//                     child: Image.asset('assets/images/google.png'),
//                   ),

//                   SizedBox(width: 20.w(context)),
//                   ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       shape: BeveledRectangleBorder(
//                         borderRadius: BorderRadius.circular(3),
//                       ),
//                       fixedSize: Size(65.w(context), 45.h(context)),
//                     ),
//                     child: Image.asset('assets/images/facebook.png'),
//                   ),
//                   SizedBox(width: 20.w(context)),
//                   ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       shape: BeveledRectangleBorder(
//                         borderRadius: BorderRadius.circular(3),
//                       ),
//                       fixedSize: Size(65.w(context), 45.h(context)),
//                     ),
//                     child: Image.asset('assets/images/google.png'),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 34.h(context)),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "Dont'n have an account?",
//                     style: TextStyle(
//                       fontSize: 14.sp(context),
//                       fontWeight: FontWeight.w300,
//                     ),
//                   ),
//                   Text(
//                     'Sign Up',
//                     style: TextStyle(
//                       decoration: TextDecoration.underline,
//                       color: Color.fromARGB(255, 1, 127, 177),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 32.h(context)),
//               Text(
//                 "By singning in,you agree to our",
//                 style: TextStyle(
//                   fontSize: 12.sp(context),
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               SizedBox(height: 10.h(context)),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "Terms of Service ",
//                     style: TextStyle(
//                       color: Color.fromARGB(255, 1, 127, 177),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     "&",
//                     style: TextStyle(
//                       fontSize: 12.sp(context),
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),

//                   Text(
//                     " Privacy Policy",
//                     style: TextStyle(
//                       color: Color.fromARGB(255, 1, 127, 177),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
