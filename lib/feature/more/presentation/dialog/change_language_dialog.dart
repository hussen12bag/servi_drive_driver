
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/resource/color_manager.dart';
import '../../../../../core/resource/font_manager.dart';
import '../../../../../core/resource/size_manager.dart';
import '../../../../core/resource/key_manger.dart';
import '../../../../core/storage/shared/shared_pref.dart';
import '../../../../core/widget/button/main_app_button.dart';
import '../../../../core/widget/drop_down/NameAndId.dart';
import '../../../../core/widget/drop_down/drop_down_form_field.dart';
import '../../../../core/widget/text/app_text_widget.dart';
import '../../../../router/router.dart';

///
/// created by eng nour othman ***
/// at 7/4/2025
///
///
void showChangeLanguageDialog({required BuildContext context}) {
  String? selectedLanguage;
  bool isArabic = AppSharedPreferences.getLanguage() ==
      AppKeyManager.arabicLocalizationCode;
  List<NameAndId> options = [
    NameAndId(name: "arabic".tr(), id: AppKeyManager.arabicLocalizationCode),
    NameAndId(name: "english".tr(), id: AppKeyManager.englishLocalizationCode),
  ];

  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadiusManager.r20)),
        ),
        insetPadding: EdgeInsets.symmetric(
          horizontal: AppWidthManager.w4,
        ),
        elevation: 0,
        backgroundColor: AppColorManager.white,
        child: SizedBox(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(AppWidthManager.w3Point8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: AppHeightManager.h2point5,
                  ),
                  AppTextWidget(
                    text: "language".tr(),
                    fontWeight: FontWeight.w600,
                    fontSize: FontSizeManager.fs18,
                    overflow: TextOverflow.visible,
                    color: AppColorManager.black,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: AppHeightManager.h1,
                  ),
                  AppTextWidget(
                    text: "chooseYourFavoriteLanguage".tr(),
                    fontWeight: FontWeight.w500,
                    fontSize: FontSizeManager.fs15,
                    color: AppColorManager.grey,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: AppHeightManager.h1point8,
                  ),
                  DropDownFormFieldWidget(
                    onChanged: (value) {
                      selectedLanguage = value?.id;
                    },
                    options: options,
                    hintFontColor: AppColorManager.textAppColor,
                    hintFontWeight: FontWeight.w500,
                    hint: isArabic == true ? "arabic".tr() : "english".tr(),
                  ),
                  SizedBox(
                    height: AppHeightManager.h3point4,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: MainAppButton(
                          padding: EdgeInsets.symmetric(
                              horizontal: AppWidthManager.w10),
                          borderRadius:
                              BorderRadius.circular(AppRadiusManager.r15),
                          height: AppHeightManager.h6,
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          alignment: Alignment.center,
                          child: AppTextWidget(
                            text: "cancel".tr(),
                            fontSize: FontSizeManager.fs16,
                            color: AppColorManager.mainColor,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: AppWidthManager.w1Point2,
                      ),
                      Expanded(
                        child: MainAppButton(
                          color: AppColorManager.mainColor,
                          padding: EdgeInsets.symmetric(
                              horizontal: AppWidthManager.w10),
                          borderRadius:
                              BorderRadius.circular(AppRadiusManager.r15),
                          height: AppHeightManager.h6,
                          onTap: () {
                            if (selectedLanguage == null) {
                              Navigator.of(context).pop();
                              return;
                            }
                            EasyLocalization.of(context)
                                ?.setLocale(Locale(selectedLanguage!))
                                .then((value) {
                              AppSharedPreferences.cashLanguage(
                                  language: selectedLanguage!);
                              options = [];

                              Navigator.of(context).pushNamedAndRemoveUntil(
                                RouteNamedScreens.splash,
                                (route) => false,
                              );
                              return;
                            });
                          },
                          alignment: Alignment.center,
                          child: AppTextWidget(
                            text: "save".tr(),
                            fontSize: FontSizeManager.fs16,
                            color: AppColorManager.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: AppHeightManager.h1point8,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
