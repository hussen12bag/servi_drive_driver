import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/injection/injection_container.dart';
import '../../../../core/resource/color_manager.dart';
import '../../../../core/resource/font_manager.dart';
import '../../../../core/resource/cubit_status_manager.dart';
import '../../../../core/resource/size_manager.dart';
import '../../../../core/widget/button/main_app_button.dart';
import '../../../../core/widget/loading/app_circular_progress_widget.dart';
import '../../../../core/widget/snack_bar/note_message.dart';
import '../../../../core/widget/text/app_text_widget.dart';
import '../../../feature/home/presentation/cubit/make_offer_cubit/make_offer_cubit.dart';
import '../../../feature/home/presentation/cubit/make_offer_cubit/make_offer_state.dart';

typedef OnOfferSubmitted = void Function();

void showMakeOfferDialog({
  required BuildContext context,
  required String tripId,
  required num tripBudget,
  OnOfferSubmitted? onOfferSubmitted,
}) {
  final TextEditingController offerController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return BlocProvider(
        create: (context) => sl<MakeOfferCubit>(),
        child: BlocConsumer<MakeOfferCubit, MakeOfferState>(
          listener: (context, state) {
            if (state.status == CubitStatus.error) {
              NoteMessage.showErrorSnackBar(
                context: context,
                text: state.error ?? "somethingWentWrong".tr(),
              );
            } else if (state.status == CubitStatus.success) {
              Navigator.of(context).pop();
              offerController.clear();
              descriptionController.clear();
              context.read<MakeOfferCubit>().resetState();
              NoteMessage.showSuccessSnackBar(
                context: context,
                text: "offerSubmittedSuccessfully".tr(),
              );
              onOfferSubmitted?.call();
            }
          },
          builder: (context, state) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              contentPadding: EdgeInsets.only(
                left: AppWidthManager.w4,
                right: AppWidthManager.w4,
                top: AppHeightManager.h05,
                bottom: AppHeightManager.h3,
              ),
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
                children: [
                  AppTextWidget(
                    text: "${"tripBudget".tr()}: \$${tripBudget.toStringAsFixed(2)}",
                    fontWeight: FontWeight.w600,
                    fontSize: FontSizeManager.fs16,
                    color: AppColorManager.lightMainColor,
                  ),
                  SizedBox(height: AppHeightManager.h2),
                  TextField(
                    controller: offerController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "yourOfferAmount".tr(),
                      hintText: "enterYourOfferAmount".tr(),
                      prefixText: "\$ ",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: AppHeightManager.h2),
                  TextField(
                    controller: descriptionController,
                    keyboardType: TextInputType.text,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "offerDescription".tr(),
                      hintText: "enterOfferDescription".tr(),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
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
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        offerController.clear();
                        descriptionController.clear();
                        context.read<MakeOfferCubit>().resetState();
                      },
                      child: AppTextWidget(
                        text: "cancel".tr(),
                        color: AppColorManager.grey,
                      ),
                    ),
                    MainAppButton(
                      width: AppWidthManager.w38,
                      height: AppHeightManager.h5,
                      onTap: () {
                        final offerAmount = double.tryParse(offerController.text);
                        if (offerAmount != null && offerAmount > 0 && offerAmount <= tripBudget) {
                          context.read<MakeOfferCubit>().makeOffer(
                            context: context,
                            tripId: tripId,
                            offerAmount: offerAmount,
                            description: descriptionController.text.isNotEmpty 
                                ? descriptionController.text 
                                : null,
                          );
                        } else {
                          NoteMessage.showErrorSnackBar(
                            context: context,
                            text: "pleaseEnterValidOfferAmount".tr(),
                          );
                        }
                      },
                      alignment: Alignment.center,
                      color: AppColorManager.mainColor,
                      child: state.status == CubitStatus.loading
                          ? const AppCircularProgressWidget()
                          : AppTextWidget(
                              text: "submitOffer".tr(),
                              color: AppColorManager.white,
                              fontSize: FontSizeManager.fs16,
                            ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
