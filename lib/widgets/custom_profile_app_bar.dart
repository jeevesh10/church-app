import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomProfileAppBar - A reusable app bar component with user profile information
 *
 * Features:
 * - User profile image with circular design
 * - Username and status text display
 * - Customizable action button with tap handling
 * - Responsive design using SizeUtils
 * - Implements PreferredSizeWidget for proper AppBar integration
 *
 * @param profileImagePath - Path to the user's profile image
 * @param username - User's display name or handle
 * @param statusText - Status message to display below username
 * @param actionIconPath - Path to the action icon (default: search icon)
 * @param onActionTap - Callback function when action button is tapped
 * @param backgroundColor - Background color of the app bar
 */
class CustomProfileAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  CustomProfileAppBar({
    Key? key,
    this.profileImagePath,
    this.username,
    this.statusText,
    this.actionIconPath,
    this.onActionTap,
    this.backgroundColor,
  }) : super(key: key);

  /// Path to the user's profile image
  final String? profileImagePath;

  /// User's display name or handle
  final String? username;

  /// Status message displayed below username
  final String? statusText;

  /// Path to the action icon
  final String? actionIconPath;

  /// Callback function when action button is tapped
  final VoidCallback? onActionTap;

  /// Background color of the app bar
  final Color? backgroundColor;

  @override
  Size get preferredSize => Size.fromHeight(70.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? appTheme.transparentCustom,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: 70.h,
      flexibleSpace: Container(
        padding: EdgeInsets.symmetric(horizontal: 19.h),
        child: Row(
          children: [
            _buildProfileImage(),
            SizedBox(width: 10.h),
            _buildUserInfo(),
            Spacer(),
            _buildActionButton(),
          ],
        ),
      ),
    );
  }

  /// Builds the circular profile image
  Widget _buildProfileImage() {
    return Container(
      width: 42.h,
      height: 42.h,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.h)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.h),
        child: CustomImageView(
          imagePath: profileImagePath ?? ImageConstant.imgEllipse1,
          height: 42.h,
          width: 42.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  /// Builds the user information column
  Widget _buildUserInfo() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            username ?? "@UserNoOne1",
            style: TextStyleHelper.instance.body12BoldInter.copyWith(
              height: 1.25,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          SizedBox(height: 1.h),
          Text(
            statusText ?? "Today you have N tasks",
            style: TextStyleHelper.instance.body12RegularInter.copyWith(
              height: 1.25,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ],
      ),
    );
  }

  /// Builds the action button
  Widget _buildActionButton() {
    return GestureDetector(
      onTap: onActionTap,
      child: CustomImageView(
        imagePath: actionIconPath ?? ImageConstant.imgSearch,
        height: 42.h,
        width: 42.h,
      ),
    );
  }
}
