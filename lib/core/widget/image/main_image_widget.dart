// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shimmer/shimmer.dart';

import '../../resource/color_manager.dart';
import '../../resource/image_manager.dart';
class MainImageWidget extends StatelessWidget {
  const MainImageWidget({
    Key? key,
    this.imageUrl = '',
    this.imagePath,
    this.placeholderUrl,
    this.fit,
    this.width,
    this.height,
    this.shape,
    this.borderRadius,
  }) : super(key: key);
  final String imageUrl;
  final String? imagePath;
  final String? placeholderUrl;
  final BoxFit? fit;
  final double? width;
  final double? height;
  final BoxShape? shape;
  final BorderRadiusGeometry? borderRadius;

  bool _isUrl(String? path) {
    if (path == null) return false;
    return path.startsWith('http://') || path.startsWith('https://');
  }

  @override
  Widget build(BuildContext context) {
    // Priority 1: Use imageUrl if provided
    if (imageUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit ?? BoxFit.cover,
        errorWidget: (context, url, error) => Image.asset(
          AppImageManager.placeholder,
          fit: fit ?? BoxFit.cover,
          width: width,
          height: height,
        ),
        progressIndicatorBuilder: (context, url, progress) {
          return MainProgressImageWidget(width: width, height: height);
        },
      );
    }
    
    // Priority 2: Use imagePath if provided
    if (imagePath != null) {
      // Check if imagePath is actually a URL
      if (_isUrl(imagePath)) {
        return CachedNetworkImage(
          imageUrl: imagePath!,
          width: width,
          height: height,
          fit: fit ?? BoxFit.cover,
          errorWidget: (context, url, error) => Image.asset(
            AppImageManager.placeholder,
            fit: fit ?? BoxFit.cover,
            width: width,
            height: height,
          ),
          progressIndicatorBuilder: (context, url, progress) {
            return MainProgressImageWidget(width: width, height: height);
          },
        );
      }
      
      // Otherwise, treat it as a local asset
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          image: DecorationImage(
            image: AssetImage(imagePath!),
            fit: fit ?? BoxFit.cover,
          ),
        ),
      );
    }
    
    // Priority 3: Show placeholder
    return MainProgressImageWidget(width: width, height: height);
  }
}

class MainProgressImageWidget extends StatelessWidget {
  const MainProgressImageWidget({super.key, this.width, this.height});

  final double? width, height;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColorManager.white,
      highlightColor: AppColorManager.white,
      child: Container(
        width: width,
        height: height,
        decoration:  const BoxDecoration(
          color: AppColorManager.shimmerBaseColor,
        ),
      ),
    );
  }
}
