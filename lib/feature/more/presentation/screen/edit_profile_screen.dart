import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 
import 'package:servi_drive_driver/core/helper/car_image_helper.dart';
import 'package:servi_drive_driver/core/resource/color_manager.dart';
import 'package:servi_drive_driver/core/resource/cubit_status_manager.dart';
import 'package:servi_drive_driver/core/resource/font_manager.dart';
 import 'package:servi_drive_driver/core/resource/size_manager.dart';
import 'package:servi_drive_driver/core/widget/app_bar/main_app_bar.dart';
import 'package:servi_drive_driver/core/widget/bottom_sheet/main_app_bottom_sheet.dart';
import 'package:servi_drive_driver/core/widget/container/shimmer_container.dart';
import 'package:servi_drive_driver/core/widget/drop_down/NameAndId.dart';
 import 'package:servi_drive_driver/core/widget/form_field/title_app_form_filed.dart';
import 'package:servi_drive_driver/core/widget/image/main_image_widget.dart';
import 'package:servi_drive_driver/core/widget/snack_bar/note_message.dart';
 

import '../../domain/entity/request/edit_profile_request_entity.dart';
import '../../domain/entity/response/profile_response_entity.dart';
import '../cubit/edit_profile_cubit/edit_profile_cubit.dart';
import '../cubit/edit_profile_cubit/edit_profile_state.dart';
import '../cubit/get_profile_cubit/get_profile_cubit.dart';
import '../cubit/get_profile_cubit/get_profile_state.dart';
import '../shimmer/edit_profile_shimmer.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  EditProfileRequestEntity editProfileRequestEntity =
      EditProfileRequestEntity();
  List<NameAndId> genders = [
    NameAndId(name: "male".tr(), id: "Male"),
    NameAndId(name: "female".tr(), id: "Female"),
  ];
  NameAndId? selectedGender;
  DateTime? selectedDateOfBirth;
  File? profileImage;
  
  // Car images: can be File (newly selected) or String (URL from server)
  List<dynamic> carImages = [];

  @override
  void initState() {
    super.initState();
    // Profile data is already loaded by GetProfileCubit in the router
    // No need to call it again here as it's already initialized with getProfile()
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        appBar: MainAppBar(title: "editProfile".tr()),
        bottomSheet: BlocConsumer<EditProfileCubit, EditProfileState>(
          listener: (context, state) {
            if (state.status == CubitStatus.error) {
              NoteMessage.showErrorSnackBar(context: context, text: state.error);
            }
            if (state.status == CubitStatus.success) {
              NoteMessage.showSuccessSnackBar(
                  context: context, text: 'profileUpdatedSuccessfully'.tr());
              Navigator.of(context).pop();
            }
          },
          builder: (context, state) {
            if (state.status == CubitStatus.loading) {
              return Padding(
                padding: EdgeInsets.all(AppWidthManager.w3Point8),
                child: ShimmerContainer(
                    width: AppWidthManager.w100,
                    height: AppHeightManager.h6point6),
              );
            }
            return MainAppBottomSheet(onTap: () => context.read<EditProfileCubit>().editProfile(context: context, entity: editProfileRequestEntity),title: "saveChanges".tr(),
              

            );
          },
        ),
        body: SafeArea(
          child: BlocConsumer<GetProfileCubit, GetProfileState>(
            listener: (context, state) {
              if (state.status == CubitStatus.success && state.profile != null) {
                fillFormWithProfileData(state.profile!);
              }
            },
            builder: (context, state) {
              if (state.status == CubitStatus.loading) {
                return const EditProfileShimmer();
              }

              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(AppWidthManager.w3Point8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: AppHeightManager.h4,
                      ),
                      TitleAppFormFiled(
                        isRequired: true,
                        hint: "Car Brand".tr(),
                        title: "Car Brand".tr(),
                        initValue: editProfileRequestEntity.carBrand,
                        onChanged: (value) {
                          editProfileRequestEntity =
                              editProfileRequestEntity.copyWith(carBrand: value);
                          return null;
                        },
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(
                        height: AppHeightManager.h1point8,
                      ),
                      TitleAppFormFiled(
                        isRequired: true,
                        hint: "Car Condition".tr(),
                        initValue: editProfileRequestEntity.carCondition,
                        title: "Car Condition".tr(),
                        onChanged: (value) {
                          editProfileRequestEntity =
                              editProfileRequestEntity.copyWith(carCondition: value);
                          return null;
                        },
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(
                        height: AppHeightManager.h2point5,
                      ),
                      TitleAppFormFiled(
                        isRequired: true,
                        title: "Number of Seats".tr(),
                        hint: "Number of Seats".tr(),
                        initValue: editProfileRequestEntity.numberOfSeats?.toString() ,
                        onChanged: (value) {
                          editProfileRequestEntity =
                              editProfileRequestEntity.copyWith(numberOfSeats: int.parse(value ?? "0"));
                          return null;
                        },
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(
                        height: AppHeightManager.h2point5,
                      ),
                      TitleAppFormFiled(
                        isRequired: true,
                        title: "Plate Number".tr(),
                        hint: "Plate Number".tr(),
                        initValue: editProfileRequestEntity.plateNumber,
                        onChanged: (value) {
                          editProfileRequestEntity =
                              editProfileRequestEntity.copyWith(plateNumber: value);
                          return null;
                        },
                        validator: (value) {
                          return null;
                        },
                      ),
                      SizedBox(
                        height: AppHeightManager.h2point5,
                      ),
                      // Car Images Section
                      Text(
                        "Car Images".tr(),
                        style: TextStyle(
                          fontSize: FontSizeManager.fs16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(
                        height: AppHeightManager.h1point2,
                      ),
                      _buildCarImagesSection(),
                      SizedBox(
                        height: AppHeightManager.h4,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void fillFormWithProfileData(ProfileResponseEntity profile) {
      setState(() {
        editProfileRequestEntity = editProfileRequestEntity.copyWith(
            carBrand: profile.carBrand,
            carCondition: profile.carCondition,
            numberOfSeats: profile.numberOfSeats?.toInt(),
            plateNumber: profile.plateNumber);
        
        // Load existing car images from profile
        if (profile.carImages != null && profile.carImages!.isNotEmpty) {
          carImages = List.from(profile.carImages!);
        }
      });
    }

  Widget _buildCarImagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Images Grid
        if (carImages.isNotEmpty)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: carImages.length,
            itemBuilder: (context, index) {
              return _buildImageItem(index);
            },
          ),
        
        // Add Image Button
        SizedBox(
          height: AppHeightManager.h1point2,
        ),
        InkWell(
          onTap: _showImageSourceDialog,
          child: Container(
            height: AppHeightManager.h12,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColorManager.mainColor,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_photo_alternate,
                  color: AppColorManager.mainColor,
                  size: 24,
                ),
                SizedBox(width: AppWidthManager.w2),
                Text(
                  "Add Car Images".tr(),
                  style: TextStyle(
                    color: AppColorManager.mainColor,
                    fontSize: FontSizeManager.fs14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImageItem(int index) {
    final image = carImages[index];
    final isFile = image is File;
    final isString = image is String;
    
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColorManager.mainGreyColor,
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: isFile
                ? Image.file(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  )
                : isString && image.startsWith('http')
                    ? MainImageWidget(
                        imageUrl: image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      )
                    : isString && image.startsWith('data:image')
                        ? CarImageHelper.buildCarImageWidget(image)
                        : Container(
                            color: AppColorManager.mainGreyColor,
                            child: Icon(
                              Icons.image,
                              color: AppColorManager.grey,
                            ),
                          ),
          ),
        ),
        // Delete Button
        Positioned(
          top: 4,
          right: 4,
          child: InkWell(
            onTap: () => _removeImage(index),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.close,
                color: AppColorManager.white,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.photo_library, color: AppColorManager.mainColor),
              title: Text("Choose from Gallery".tr()),
              onTap: () {
                Navigator.pop(context);
                _pickImagesFromGallery();
              },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt, color: AppColorManager.mainColor),
              title: Text("Take Photo".tr()),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromCamera();
              },
            ),
            ListTile(
              leading: Icon(Icons.photo, color: AppColorManager.mainColor),
              title: Text("Choose Multiple from Gallery".tr()),
              onTap: () {
                Navigator.pop(context);
                _pickMultipleImages();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImageFromCamera() async {
    final image = await CarImageHelper.handlePickImageFromCamera();
    if (image != null) {
      setState(() {
        carImages.add(image);
      });
      _updateCarImagesInEntity();
    }
  }

  Future<void> _pickImagesFromGallery() async {
    final image = await CarImageHelper.handlePickImageFromGallery();
    if (image != null) {
      setState(() {
        carImages.add(image);
      });
      _updateCarImagesInEntity();
    }
  }

  Future<void> _pickMultipleImages() async {
    final images = await CarImageHelper.handlePickMultipleImages();
    if (images != null && images.isNotEmpty) {
      setState(() {
        carImages.addAll(images);
      });
      _updateCarImagesInEntity();
    }
  }

  void _removeImage(int index) {
    setState(() {
      carImages.removeAt(index);
    });
    _updateCarImagesInEntity();
  }

  void _updateCarImagesInEntity() {
    final base64Images = CarImageHelper.convertCarImagesToBase64(carImages);
    editProfileRequestEntity = editProfileRequestEntity.copyWith(
      carImages: base64Images,
    );
  }
  }
