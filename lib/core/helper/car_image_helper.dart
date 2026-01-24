import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../resource/color_manager.dart';
import 'app_image_helper.dart';
import 'file_helper.dart';

abstract class CarImageHelper {
  /// Pick a single image from camera without cropping
  static Future<File?> pickImageFromCamera() async {
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxHeight: 1200,
        maxWidth: 1200,
        imageQuality: 85,
      );
      if (photo == null) return null;
      return File(photo.path);
    } catch (error) {
      return null;
    }
  }

  /// Pick a single image from gallery without cropping
  static Future<File?> pickImageFromGallery() async {
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxHeight: 1200,
        maxWidth: 1200,
        imageQuality: 85,
      );
      if (photo == null) return null;
      return File(photo.path);
    } catch (error) {
      return null;
    }
  }

  /// Pick multiple images from gallery without cropping
  static Future<List<File>?> pickMultipleImages() async {
    try {
      List<XFile> photos = await ImagePicker().pickMultiImage(
        maxHeight: 1200,
        maxWidth: 1200,
        imageQuality: 85,
      );

      if (photos.isEmpty) return null;

      return photos.map((photo) => File(photo.path)).toList();
    } catch (error) {
      return null;
    }
  }

  static Widget buildBase64ImageWidget({
    required String base64String,
    BoxFit fit = BoxFit.cover,
    double? width,
    double? height,
    BorderRadius? borderRadius,
  }) {
    try {
      String base64Data = base64String;
      if (base64String.contains(',')) {
        base64Data = base64String.split(',')[1];
      }

      Widget imageWidget = AppImageHelper.convertBase46Decoder(image: base64Data);
      
      if (width != null || height != null) {
        imageWidget = SizedBox(
          width: width,
          height: height,
          child: imageWidget,
        );
      }

      if (borderRadius != null) {
        return ClipRRect(
          borderRadius: borderRadius,
          child: imageWidget,
        );
      }

      return imageWidget;
    } catch (e) {
      return Container(
        width: width,
        height: height,
        color: AppColorManager.mainGreyColor,
        child: Icon(
          Icons.broken_image,
          color: AppColorManager.grey,
        ),
      );
    }
  }

  static List<String> convertCarImagesToBase64(List<dynamic> images) {
    List<String> base64Images = [];

    for (var image in images) {
      if (image is File) {
        String base64String = FileHelper.convertToBase64WithHeader(file: image);
        base64Images.add(base64String);
      } else if (image is String) {
        base64Images.add(image);
      }
    }

    return base64Images;
  }

  
  static Future<File?> handlePickImageFromCamera() async {
    return await pickImageFromCamera();
  }

  static Future<File?> handlePickImageFromGallery() async {
    return await pickImageFromGallery();
  }

 
  static Future<List<File>?> handlePickMultipleImages() async {
    return await pickMultipleImages();
  }

  static Widget buildCarImageWidget(String base64String) {
    return buildBase64ImageWidget(
      base64String: base64String,
      fit: BoxFit.cover,
      borderRadius: BorderRadius.circular(8),
    );
  }
}
