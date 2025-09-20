// import '../../../core/constants/app_colors.dart';
// import 'package:christian_dating_app/routes.dart';
// import 'package:christian_dating_app/features/prayer/presentation/widgets/prayer_card.dart';
// import 'package:christian_dating_app/widgets/primary_app_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class PrayerScreen extends StatefulWidget {
//   const PrayerScreen({super.key});
//
//   @override
//   State<PrayerScreen> createState() => _PrayerScreenState();
// }
//
// class _PrayerScreenState extends State<PrayerScreen> {
//   String _selectedOption = 'Prayer Feed';
//
//   Widget _option(String name) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _selectedOption = name;
//         });
//       },
//       child: Container(
//         width: (1.sw - 40.w - 12.w) / 2,
//         height: 40.h,
//         decoration: BoxDecoration(
//           color: name == _selectedOption ? AppColors.primary : null,
//           borderRadius: BorderRadius.circular(12.r),
//           border: name == _selectedOption
//               ? null
//               : Border.all(color: AppColors.border),
//         ),
//         child: Center(
//           child: Text(
//             name,
//             style: TextStyle(
//               color: name == _selectedOption
//                   ? AppColors.surface
//                   : AppColors.border,
//               fontSize: 14.sp,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: double.infinity,
//       color: AppColors.surface,
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             SafeArea(
//               bottom: false,
//               child: Container(
//                 padding: EdgeInsets.only(
//                   left: 20.w,
//                   right: 20.w,
//                   top: 12.w,
//                   bottom: 18.w,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Prayer Wall',
//                       style: TextStyle(
//                         color: AppColors.text,
//                         fontSize: 18.sp,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         myRoutes.push(CustomRouts.createPrayers);
//                       },
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: AppColors.primary,
//                           borderRadius: BorderRadius.circular(8.r),
//                         ),
//                         padding: EdgeInsets.symmetric(
//                           vertical: 8.w,
//                           horizontal: 12.w,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Icon(Icons.add, size: 18.w, color: AppColors.white),
//                             SizedBox(width: 8.w),
//                             Text(
//                               'Post',
//                               style: TextStyle(
//                                 color: AppColors.white,
//                                 fontSize: 14.sp,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _option('Prayer Feed'),
//                 SizedBox(width: 12.w),
//                 _option('My Prayer'),
//               ],
//             ),
//             SizedBox(height: 24.h),
//             PrayerCard(),
//             PrayerCard(),
//             PrayerCard(),
//             SizedBox(height: 36.h),
//           ],
//         ),
//       ),
//     );
//   }
// }
