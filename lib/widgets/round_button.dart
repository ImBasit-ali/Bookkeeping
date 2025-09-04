// import 'package:flutter/material.dart';
//
// class RoundButton extends StatelessWidget {
//   final String title;
//   final VoidCallback onTap;
//   final bool loading;
//   const RoundButton({super.key,
//     required this.title,
//     this.loading=false,
//     required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         height: 50,
//         width: 300,
//         decoration: BoxDecoration(
//           color: Color(0xFFF4A825),
//           borderRadius: BorderRadius.circular(20),
//         ),
//
//         child: Center(
//           child: loading? CircularProgressIndicator(strokeWidth: 2,color: Colors.white,): Text(title,style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),
//         ),
//       ),
//     );
//   }
// }
