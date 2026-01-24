import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servi_drive_driver/core/resource/cubit_status_manager.dart';
import 'package:servi_drive_driver/core/widget/container/shimmer_container.dart';
import 'package:servi_drive_driver/core/widget/snack_bar/note_message.dart';
import 'package:servi_drive_driver/feature/home/presentation/cubit/make_offer_cubit/make_offer_cubit.dart';
import 'package:servi_drive_driver/feature/home/presentation/cubit/make_offer_cubit/make_offer_state.dart';

import '../../../../core/resource/color_manager.dart';
import '../../../../core/resource/font_manager.dart';
import '../../../../core/resource/size_manager.dart';
import '../../../../core/widget/button/main_app_button.dart';
import '../../../../core/widget/text/app_text_widget.dart';

void showMakeOfferDialog({
  required BuildContext context,
  required String tripId,
  required num tripBudget,
}) {
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          bool validatePrice(String value, {bool showError = false}) {
            if (value.isEmpty) {
              if (showError) {
                NoteMessage.showErrorSnackBar(
                  context: context,
                  text: "Please enter an offer amount",
                );
              }
              return false;
            }
            
            final price = double.tryParse(value);
            if (price == null) {
              if (showError) {
                NoteMessage.showErrorSnackBar(
                  context: context,
                  text: "Please enter a valid number",
                );
              }
              return false;
            }
            
            if (price <= 0) {
              if (showError) {
                NoteMessage.showErrorSnackBar(
                  context: context,
                  text: "Amount must be greater than 0",
                );
              }
              return false;
            }
            
            if (price > tripBudget.toDouble()) {
              if (showError) {
                NoteMessage.showErrorSnackBar(
                  context: context,
                  text: "Amount cannot exceed \$${tripBudget.toStringAsFixed(2)}",
                );
              }
              return false;
            }
            
            return true;
          }
          
          return AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(AppRadiusManager.r10))),
        contentPadding: EdgeInsets.only(
            left: AppWidthManager.w4,
            right: AppWidthManager.w4,
            top: AppHeightManager.h05,
            bottom: AppHeightManager.h3),
        insetPadding: EdgeInsets.symmetric(
          horizontal: AppWidthManager.w4,
        ),
        elevation: 0,
        backgroundColor: AppColorManager.white,
        title: Padding(
          padding: EdgeInsets.only(bottom: AppHeightManager.h1point5),
          child: AppTextWidget(
            text: "makeOffer".tr(),
            fontWeight: FontWeight.w600,
            fontSize: FontSizeManager.fs18,
            overflow: TextOverflow.visible,
            color: AppColorManager.textAppColor,
            textAlign: TextAlign.center,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(AppWidthManager.w3),
              decoration: BoxDecoration(
                color: AppColorManager.lightMainColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppRadiusManager.r8),
                border: Border.all(
                    color: AppColorManager.lightMainColor.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColorManager.lightMainColor,
                    size: 20,
                  ),
                  SizedBox(width: AppWidthManager.w2),
                  Expanded(
                    child: AppTextWidget(
                      text:
                          "${"tripBudget".tr()}: \$${tripBudget.toStringAsFixed(2)}",
                      fontWeight: FontWeight.w600,
                      fontSize: FontSizeManager.fs16,
                      color: AppColorManager.lightMainColor,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppHeightManager.h2),

            // Price Input
            AppTextWidget(
              text: "yourOfferAmount".tr(),
              fontWeight: FontWeight.w600,
              fontSize: FontSizeManager.fs16,
              color: AppColorManager.textAppColor,
            ),
            SizedBox(height: AppHeightManager.h1),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
              ],
              decoration: InputDecoration(
                hintText: "enterYourOfferAmount".tr(),
                prefixText: "\$ ",
                helperText: "Max: \$${tripBudget.toStringAsFixed(2)}",
                helperMaxLines: 1,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadiusManager.r8),
                  borderSide: BorderSide(color: AppColorManager.borderGrey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadiusManager.r8),
                  borderSide: BorderSide(color: AppColorManager.borderGrey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadiusManager.r8),
                  borderSide: BorderSide(color: AppColorManager.lightMainColor),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppWidthManager.w3,
                  vertical: AppHeightManager.h2,
                ),
              ),
            ),

            SizedBox(height: AppHeightManager.h2),

            // Description Input
            AppTextWidget(
              text: "offerDescription".tr(),
              fontWeight: FontWeight.w600,
              fontSize: FontSizeManager.fs16,
              color: AppColorManager.textAppColor,
            ),
            SizedBox(height: AppHeightManager.h1),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "enterOfferDescription".tr(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadiusManager.r8),
                  borderSide: BorderSide(color: AppColorManager.borderGrey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadiusManager.r8),
                  borderSide: BorderSide(color: AppColorManager.borderGrey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadiusManager.r8),
                  borderSide: BorderSide(color: AppColorManager.lightMainColor),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppWidthManager.w3,
                  vertical: AppHeightManager.h2,
                ),
              ),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MainAppButton(
                padding: EdgeInsets.symmetric(horizontal: AppWidthManager.w10),
                height: AppHeightManager.h5,
                onTap: () {
                  Navigator.of(context).pop();
                  priceController.dispose();
                  descriptionController.dispose();
                },
                color: AppColorManager.white,
                borderColor: AppColorManager.borderGrey,
                outLinedBorde: true,
                alignment: Alignment.center,
                child: AppTextWidget(
                  text: "cancel".tr(),
                  fontSize: FontSizeManager.fs16,
                  color: AppColorManager.textAppColor,
                ),
              ),
              BlocConsumer<MakeOfferCubit, MakeOfferState>(
                listener: (context, state) {
                  // TODO: implement listener
                },
                builder: (context, state) {
                  if(state.status == CubitStatus.loading){
                    return ShimmerContainer(width: AppWidthManager.w45, height: AppHeightManager.h6);

                  }
                  return MainAppButton(
                    borderRadius: BorderRadius.circular(AppRadiusManager.r10),
                    width: AppWidthManager.w38,
                    height: AppHeightManager.h5,
                    onTap: () {
                      final priceText = priceController.text.trim();
                      final description = descriptionController.text.trim();

                      // Validate before submitting
                      if (!validatePrice(priceText, showError: true)) {
                        return;
                      }

                      final proposedPrice = double.tryParse(priceText);
                      if (proposedPrice == null || proposedPrice <= 0) {
                        NoteMessage.showErrorSnackBar(
                          context: context,
                          text: "Please enter a valid amount",
                        );
                        return;
                      }

                      if (proposedPrice > tripBudget.toDouble()) {
                        NoteMessage.showErrorSnackBar(
                          context: context,
                          text: "Amount cannot exceed \$${tripBudget.toStringAsFixed(2)}",
                        );
                        return;
                      }

                      context.read<MakeOfferCubit>().makeOffer(
                          context: context,
                          tripId: tripId,
                          offerAmount: proposedPrice,
                          description: description);
                    },
                    alignment: Alignment.center,
                    color: AppColorManager.lightMainColor,
                    child: AppTextWidget(
                      text: "submitOffer".tr(),
                      color: AppColorManager.white,
                      fontSize: FontSizeManager.fs16,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
          );
        },
      );
    },
  );
}
