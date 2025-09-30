import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomSearchView - A reusable search input component with customizable styling
 *
 * This widget provides a search input field with the following features:
 * - Customizable placeholder text
 * - Optional search icon on the right side
 * - Configurable colors, padding, and border styling
 * - Form validation support
 * - Responsive design using SizeUtils
 * - Keyboard type optimization for search
 *
 * @param controller TextEditingController for managing input text
 * @param placeholder String for placeholder text display
 * @param searchIcon String path for the search icon
 * @param backgroundColor Color for the input field background
 * @param borderColor Color for the input field border
 * @param textColor Color for the input text
 * @param placeholderColor Color for the placeholder text
 * @param borderRadius Double value for border radius
 * @param contentPadding EdgeInsets for internal padding
 * @param margin EdgeInsets for external margin
 * @param onChanged Callback function for text changes
 * @param onSubmitted Callback function for search submission
 * @param validator Function for form validation
 * @param enabled Boolean to enable/disable the input
 * @param autofocus Boolean to auto-focus the input
 */
class CustomSearchView extends StatelessWidget {
  CustomSearchView({
    Key? key,
    this.controller,
    this.placeholder,
    this.searchIcon,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.placeholderColor,
    this.borderRadius,
    this.contentPadding,
    this.margin,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.enabled,
    this.autofocus,
  }) : super(key: key);

  /// Controller for managing the search input text
  final TextEditingController? controller;

  /// Placeholder text displayed when input is empty
  final String? placeholder;

  /// Path to the search icon image
  final String? searchIcon;

  /// Background color of the search input field
  final Color? backgroundColor;

  /// Border color of the search input field
  final Color? borderColor;

  /// Color of the input text
  final Color? textColor;

  /// Color of the placeholder text
  final Color? placeholderColor;

  /// Border radius of the search input field
  final double? borderRadius;

  /// Internal padding of the search input field
  final EdgeInsets? contentPadding;

  /// External margin of the search input field
  final EdgeInsets? margin;

  /// Callback function triggered when text changes
  final Function(String)? onChanged;

  /// Callback function triggered when search is submitted
  final Function(String)? onSubmitted;

  /// Validation function for form validation
  final String? Function(String?)? validator;

  /// Whether the search input is enabled
  final bool? enabled;

  /// Whether the search input should auto-focus
  final bool? autofocus;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.symmetric(horizontal: 4.h, vertical: 14.h),
      child: TextFormField(
        controller: controller,
        enabled: enabled ?? true,
        autofocus: autofocus ?? false,
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        validator: validator,
        style: TextStyleHelper.instance.title18RegularSFUIText.copyWith(
          color: textColor ?? Color(0xFFFFFFFF),
          height: 1.28,
        ),
        decoration: InputDecoration(
          hintText: placeholder ?? "Search",
          hintStyle: TextStyleHelper.instance.title18RegularSFUIText.copyWith(
            color: placeholderColor ?? Color(0xFFFFFFFF).withAlpha(179),
            height: 1.28,
          ),
          filled: true,
          fillColor: backgroundColor ?? Color(0xFFFFFFFF),
          contentPadding:
              contentPadding ??
              EdgeInsets.only(top: 8.h, right: 42.h, bottom: 8.h, left: 20.h),
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 16.h),
            child: CustomImageView(
              imagePath: searchIcon ?? ImageConstant.imgSearchIcon,
              height: 22.h,
              width: 22.h,
              fit: BoxFit.contain,
            ),
          ),
          suffixIconConstraints: BoxConstraints(
            minWidth: 22.h,
            minHeight: 22.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 22.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFDCEC),
              width: 1.h,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 22.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFDCEC),
              width: 1.h,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 22.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFDCEC),
              width: 1.h,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 22.h),
            borderSide: BorderSide(color: appTheme.redCustom, width: 1.h),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 22.h),
            borderSide: BorderSide(color: appTheme.redCustom, width: 1.h),
          ),
        ),
      ),
    );
  }
}
