// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:servi_drive/core/helper/date_time_helper.dart';
// import 'package:servi_drive/core/model/trip_data.dart';
// import 'package:servi_drive/core/widget/timer/countdown_timer_widget.dart';
// import 'package:servi_drive/feature/trip/presentation/screen/trip_offers_screen.dart';
// import 'package:servi_drive/router/router.dart';

// import '../../../../../core/resource/color_manager.dart';
// import '../../../../../core/resource/enum_manager.dart';
// import '../../../../../core/resource/font_manager.dart';
// import '../../../../../core/resource/size_manager.dart';
// import '../../../../../core/widget/container/decorated_container.dart';
// import '../../../../../core/widget/text/app_text_widget.dart';
// import '../../../../../core/widget/text/status_text.dart';

// class MyTripCard extends StatelessWidget {
//   final TripData trip;
//   final bool? isActiveTrip;

//   const MyTripCard({super.key, required this.trip, this.isActiveTrip});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         if (EnumManager.canceledTripCode == trip.status ||
//             EnumManager.expiredTripCode == trip.status ||
//             EnumManager.doneTripCode == trip.status) {
//           Navigator.of(context).pushNamed(
//             RouteNamedScreens.tripOffers,
//             arguments: TripOffersArgs(tripId: trip.id ?? ""),
//           );
//           return;
//         }
//         Navigator.of(context).pushNamed(
//           RouteNamedScreens.tripDetails,
//           arguments: trip.id,
//         );
//       },
//       child: DecoratedContainer(
//         margin: EdgeInsets.only(bottom: AppHeightManager.h1point8),
//         padding: EdgeInsets.all(AppWidthManager.w3Point8),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header with route name and status
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: AppTextWidget(
//                     text: trip.routeId?.routeName ?? "",
//                     fontWeight: FontWeight.w700,
//                     fontSize: FontSizeManager.fs18,
//                     color: AppColorManager.darkMainColor,
//                   ),
//                 ),
//                 StatusText(
//                     color: EnumManager.getTripStatusColor(trip.status),
//                     text: EnumManager.getTripStatusText(trip.status))
//               ],
//             ),
//             SizedBox(
//               height: AppHeightManager.h2,
//             ),

//             // Active trip specific UI
//             if (isActiveTrip == true) ...[
//               // Countdown timer
//               _buildCountdownTimer(),
//               SizedBox(
//                 height: AppHeightManager.h2,
//               ),
//               // Date and time section
//               Container(
//                 padding: EdgeInsets.all(AppWidthManager.w2),
//                 decoration: BoxDecoration(
//                   color: AppColorManager.mainGreyColor,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     _buildInfoItem(
//                       context: context,
//                       icon: Icons.calendar_today,
//                       label: "Trip Date".tr(),
//                       value: _formatDate(context, trip.tripDate),
//                     ),
//                     Container(
//                       height: 30,
//                       width: 1,
//                       color: AppColorManager.borderGrey,
//                     ),
//                     _buildInfoItem(
//                       context: context,
//                       icon: Icons.access_time,
//                       label: "Time".tr(),
//                       value: _formatTime(context, trip.tripTime),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: AppHeightManager.h2,
//               ),
//             ],

//             // Trip details row
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.people,
//                       size: 18,
//                       color: AppColorManager.darkMainColor,
//                     ),
//                     SizedBox(width: AppWidthManager.w1),
//                     AppTextWidget(
//                       text:
//                           "${trip.numberOfTravelers ?? 0} ${"Travellers".tr()}",
//                       fontWeight: FontWeight.w600,
//                       fontSize: FontSizeManager.fs15,
//                       color: AppColorManager.darkMainColor,
//                     ),
//                   ],
//                 ),
//                 Container(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: AppWidthManager.w2,
//                       vertical: AppHeightManager.h1),
//                   decoration: BoxDecoration(
//                     color: AppColorManager.lightMainColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       AppTextWidget(
//                         text: "tripPrice".tr(),
//                         fontWeight: FontWeight.w600,
//                         fontSize: FontSizeManager.fs14,
//                         color: AppColorManager.darkMainColor,
//                       ),
//                       SizedBox(width: AppWidthManager.w1),
//                       AppTextWidget(
//                         text: "\$${trip.budget ?? 0}",
//                         fontWeight: FontWeight.w700,
//                         fontSize: FontSizeManager.fs16,
//                         color: AppColorManager.lightMainColor,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             // Location info for non-active trips
//             if (isActiveTrip != true) ...[
//               SizedBox(
//                 height: AppHeightManager.h2,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         AppTextWidget(
//                           text: "From Location".tr(),
//                           fontWeight: FontWeight.w600,
//                           fontSize: FontSizeManager.fs14,
//                           color: AppColorManager.textGrey,
//                         ),
//                         SizedBox(height: AppHeightManager.h05),
//                         AppTextWidget(
//                           text:
//                               "${trip.fromLat?.toStringAsFixed(2) ?? '0.00'}, ${trip.fromLng?.toStringAsFixed(2) ?? '0.00'}",
//                           fontWeight: FontWeight.w500,
//                           fontSize: FontSizeManager.fs13,
//                           color: AppColorManager.grey,
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: AppWidthManager.w2),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         AppTextWidget(
//                           text: "To Location".tr(),
//                           fontWeight: FontWeight.w600,
//                           fontSize: FontSizeManager.fs14,
//                           color: AppColorManager.textGrey,
//                         ),
//                         SizedBox(height: AppHeightManager.h05),
//                         AppTextWidget(
//                           text:
//                               "${trip.toLat?.toStringAsFixed(2) ?? '0.00'}, ${trip.toLng?.toStringAsFixed(2) ?? '0.00'}",
//                           fontWeight: FontWeight.w500,
//                           fontSize: FontSizeManager.fs13,
//                           color: AppColorManager.grey,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildCountdownTimer() {
//     try {
//       if (trip.tripDate == null || trip.tripDate!.isEmpty) {
//         return const SizedBox.shrink();
//       }

//       final tripDate = DateTime.parse(trip.tripDate!).toLocal();
//       DateTime targetDateTime = tripDate;

//       // Combine date and time if tripTime exists
//       if (trip.tripTime != null && trip.tripTime!.isNotEmpty) {
//         try {
//           // Try parsing as ISO datetime first (e.g., "2026-01-09T16:17:00.000+00:00")
//           final tripTime = DateTime.parse(trip.tripTime!).toLocal();
//           targetDateTime = DateTime(
//             tripDate.year,
//             tripDate.month,
//             tripDate.day,
//             tripTime.hour,
//             tripTime.minute,
//           );
//         } catch (e) {
//           // If that fails, try parsing as time-only string (HH:mm format, e.g., "16:17")
//           try {
//             final cleanTime =
//                 trip.tripTime!.trim().split(' ')[0]; // Take only the time part
//             final timeParts = cleanTime.split(':');
//             if (timeParts.length >= 2) {
//               final hourStr = timeParts[0].trim();
//               final minuteStr = timeParts[1]
//                   .trim()
//                   .split('.')[0]
//                   .split(' ')[0]; // Handle seconds or trailing text

//               final hour = int.parse(hourStr);
//               final minute = int.parse(minuteStr);

//               // Validate hour and minute ranges
//               if (hour >= 0 && hour <= 23 && minute >= 0 && minute <= 59) {
//                 targetDateTime = DateTime(
//                   tripDate.year,
//                   tripDate.month,
//                   tripDate.day,
//                   hour,
//                   minute,
//                 );
//               }
//             }
//           } catch (e2) {
//             // If time parsing fails, use date only
//           }
//         }
//       }

//       return CountdownTimerWidget(
//         targetDateTime: targetDateTime,
//       );
//     } catch (e) {
//       return const SizedBox.shrink();
//     }
//   }

//   String _formatDate(BuildContext context, String? date) {
//     if (date == null || date.isEmpty) {
//       return "No date set".tr();
//     }
//     final lang = context.locale.languageCode;
//     return DateTimeHelper.formatDateWithDayMonthYear(date: date, lang: lang);
//   }

//   String _formatTime(BuildContext context, String? time) {
//     if (time == null || time.isEmpty) {
//       return "unknownTime".tr();
//     }
//     final lang = context.locale.languageCode;
//     final formatted = DateTimeHelper.format24HourTo12Hour(time, lang: lang);
//     return formatted.isEmpty ? "unknownTime".tr() : formatted;
//   }

//   Widget _buildInfoItem({
//     required BuildContext context,
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Icon(
//               icon,
//               size: 16,
//               color: AppColorManager.lightMainColor,
//             ),
//             SizedBox(width: AppWidthManager.w1),
//             AppTextWidget(
//               text: label,
//               fontWeight: FontWeight.w500,
//               fontSize: FontSizeManager.fs12,
//               color: AppColorManager.textGrey,
//             ),
//           ],
//         ),
//         SizedBox(height: AppHeightManager.h05),
//         AppTextWidget(
//           text: value,
//           fontWeight: FontWeight.w600,
//           fontSize: FontSizeManager.fs14,
//           color: AppColorManager.darkMainColor,
//         ),
//       ],
//     );
//   }
// }
