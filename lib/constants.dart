// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class AppStrings {
  AppStrings._();

  static const String appName = 'Pesbook';

  static const String profileName = 'Claryze Kate Paggabao';
  static const String profileShortName = 'Claryze Paggabao';
}

class AppColors {
  AppColors._();

  static const Color facebookBlue = Color.fromARGB(255, 231, 58, 237); 
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color lightGrey = Color(0xFFF1E9FF);
  static const Color background = Color(0xFFF7F3FF);
}

class ImageHelper {
  ImageHelper._();

  static bool isEmpty(String? path) => path == null || path.trim().isEmpty;

  static bool isNetwork(String path) {
    final String p = path.trim().toLowerCase();
    return p.startsWith('http://') || p.startsWith('https://');
  }

  static Widget image(
    String? path, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Alignment alignment = Alignment.center,
    Widget? fallback,
  }) {
    final Widget placeholder = fallback ??
        Container(
          width: width,
          height: height,
          color: AppColors.lightGrey,
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_not_supported_outlined,
            color: AppColors.grey,
          ),
        );

    if (isEmpty(path)) return placeholder;
    final String p = path!.trim();

    if (isNetwork(p)) {
      return Image.network(
        p,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        errorBuilder: (context, error, stackTrace) => placeholder,
      );
    }
    return Image.asset(
      p,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }

  static Widget avatar(String? path, double size) {
    final Widget icon = Container(
      width: size,
      height: size,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: Icon(Icons.person, color: AppColors.grey, size: size * 0.6),
    );
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: image(path, width: size, height: size, fallback: icon),
      ),
    );
  }
}
