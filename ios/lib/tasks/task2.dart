// import 'package:flutter/material.dart';
// //import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:Ads_app/core/extensions/responsive_extension.dart';

// class AppColors {
//   AppColors._();
//   static const Color primary = Color(0xff169C89);
//   static const Color secondary = Color(0xff999999);
// }

// class LoginScr extends StatefulWidget {
//   const LoginScr({super.key});

//   @override
//   State<LoginScr> createState() => _LoginScr();
// }

// class _LoginScr extends State<LoginScr> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xffffffff),
//       body: Stack(
//         children: [
//           Positioned(
//             left: -302,
//             top: -393,
//             child: Container(
//               width: 751,
//               height: 751,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [
//                     const Color.fromARGB(146, 76, 180, 133).withOpacity(0.35),
//                     const Color.fromARGB(148, 18, 122, 75).withOpacity(0.0),
//                   ],
//                   stops: [0.0, 1.0],
//                 ),
//               ),
//             ),
//           ),

//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(25.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(height: 80.h(context)),
//                   Text(
//                     'Welcome back!',
//                     style: TextStyle(
//                       fontSize: 31,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                   SizedBox(height: 4.h(context)),
//                   Text(
//                     'Enter your credentials to continue.',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.secondary,
//                     ),
//                   ),
//                   SizedBox(height: 37.h(context)),
//                   SizedBox(
//                     width: 343.w(context),
//                     height: 58.h(context),
//                     child: TextField(
//                       decoration: InputDecoration(
//                         filled: true,
//                         fillColor: Color(0xfff8f8f8),
//                         hintText: 'Email Address',
//                         hintStyle: TextStyle(color: AppColors.secondary),
//                         prefixIcon: Padding(
//                           padding: const EdgeInsets.all(15.0),
//                           child: Image.asset('assets/images/email.png'),
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: AppColors.secondary),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: AppColors.secondary),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10.h(context)),
//                   SizedBox(
//                     width: 343.w(context),
//                     height: 58.h(context),
//                     child: TextField(
//                       decoration: InputDecoration(
//                         filled: true,
//                         fillColor: Color(0xfff8f8f8),
//                         hintText: 'Password',
//                         hintStyle: TextStyle(color: AppColors.secondary),
//                         prefixIcon: Padding(
//                           padding: const EdgeInsets.all(15.0),
//                           child: Image.asset('assets/images/lock.png'),
//                         ),
//                         suffixIcon: Padding(
//                           padding: const EdgeInsets.all(15.0),
//                           child: Image.asset(
//                             'assets/images/green-eye-closed.png',
//                           ),
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: AppColors.secondary),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: AppColors.secondary),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10.h(context)),
//                   Text(
//                     'Forgot Password?',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: AppColors.primary,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   SizedBox(height: 10.h(context)),

//                   Container(
//                     alignment: Alignment.center,
//                     child: ElevatedButton(
//                       onPressed: () {},
//                       style: ElevatedButton.styleFrom(
//                         fixedSize: Size(343.w(context), 58.h(context)),
//                         backgroundColor: AppColors.primary,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12.r(context)),
//                         ),
//                       ),
//                       child: Text(
//                         'Log in',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 20.sp(context),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 30.h(context)),
//                   Container(
//                     alignment: Alignment.center,
//                     child: Text(
//                       'Or connect via',
//                       style: TextStyle(
//                         fontSize: 16.sp(context),
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.secondary,
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10.h(context)),
//                   Row(
//                     children: [
//                       ElevatedButton(
//                         onPressed: () {},
//                         style: ElevatedButton.styleFrom(
//                           side: BorderSide(
//                             color: const Color.fromARGB(255, 230, 223, 223),
//                           ),
//                           backgroundColor: Color(0xfff8f8f8),
//                           shape: BeveledRectangleBorder(
//                             borderRadius: BorderRadius.circular(3),
//                           ),
//                           fixedSize: Size(110.w(context), 50.h(context)),
//                         ),
//                         child: Image.asset(
//                           'assets/images/google.png',
//                           width: 20.w(context),
//                           height: 20.h(context),
//                         ),
//                       ),
//                       SizedBox(width: 7.w(context)),
//                       ElevatedButton(
//                         onPressed: () {},
//                         style: ElevatedButton.styleFrom(
//                           side: BorderSide(
//                             color: const Color.fromARGB(255, 230, 223, 223),
//                           ),
//                           backgroundColor: Color(0xfff8f8f8),
//                           shape: BeveledRectangleBorder(
//                             borderRadius: BorderRadius.circular(3),
//                           ),
//                           fixedSize: Size(110.w(context), 50.h(context)),
//                         ),
//                         child: Image.asset(
//                           'assets/images/facebook.png',
//                           width: 20.w(context),
//                           height: 20.h(context),
//                         ),
//                       ),
//                       SizedBox(width: 7.w(context)),
//                       ElevatedButton(
//                         onPressed: () {},
//                         style: ElevatedButton.styleFrom(
//                           side: BorderSide(
//                             color: const Color.fromARGB(255, 230, 223, 223),
//                           ),
//                           backgroundColor: Color(0xfff8f8f8),
//                           shape: BeveledRectangleBorder(
//                             borderRadius: BorderRadius.circular(3),
//                           ),
//                           fixedSize: Size(110.w(context), 50.h(context)),
//                         ),
//                         child: Image.asset(
//                           'assets/images/apple.png',
//                           width: 20.w(context),
//                           height: 20.h(context),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 100.h(context)),
//                   Container(
//                     alignment: Alignment.center,
//                     child: Text(
//                       'By logging, you are agreeing woth our',
//                       style: TextStyle(
//                         fontSize: 16.sp(context),
//                         color: AppColors.secondary,
//                       ),
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         "Terms of Service ",
//                         style: TextStyle(
//                           decoration: TextDecoration.underline,
//                           decorationColor: AppColors.primary,

//                           color: AppColors.primary,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         "and",
//                         style: TextStyle(
//                           color: AppColors.secondary,
//                           fontSize: 12.sp(context),
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),

//                       Text(
//                         " Privacy Policy",
//                         style: TextStyle(
//                           decoration: TextDecoration.underline,
//                           decorationColor: AppColors.primary,
//                           color: AppColors.primary,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 30.h(context)),
//                   Container(
//                     width: double.infinity,
//                     height: 50.h(context),
//                     alignment: Alignment.center,
//                     color: const Color(0xffE8F3F2),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           "Don't have account? ",
//                           style: TextStyle(
//                             color: AppColors.secondary,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           'Register',
//                           style: TextStyle(
//                             decoration: TextDecoration.underline,
//                             decorationColor: AppColors.primary,
//                             color: AppColors.primary,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
