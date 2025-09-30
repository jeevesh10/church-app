import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/custom_profile_app_bar.dart';
import '../../widgets/custom_search_view.dart';
import './bloc/activity_overview_bloc.dart';
import './widgets/song_item_widget.dart';

class ActivityOverviewInitialPage extends StatelessWidget {
  const ActivityOverviewInitialPage({Key? key}) : super(key: key);

  static Widget builder(BuildContext context) {
    return ActivityOverviewInitialPage();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityOverviewBloc, ActivityOverviewState>(
      builder: (context, state) {
        return Scaffold(
          appBar: CustomProfileAppBar(
            profileImagePath: ImageConstant.imgEllipse1,
            username: '@UserNoOne1',
            statusText: 'Today you have N tasks',
            actionIconPath: ImageConstant.imgSearch,
            onActionTap: () {
              // Handle search action
            },
            backgroundColor: appTheme.whiteCustom,
          ),
          backgroundColor: appTheme.white_A700,
          body: Container(
            width: double.infinity,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 4.h, vertical: 4.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 14.h, left: 4.h),
                        width: MediaQuery.of(context).size.width * 0.68,
                        child: Text(
                          'Overview of your activities',
                          style: TextStyleHelper.instance.headline32BoldAlmarai
                              .copyWith(height: 1.19),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          top: 14.h,
                          left: 4.h,
                          right: 4.h,
                        ),
                        child: CustomSearchView(
                          placeholder: 'Search ',
                          searchIcon: ImageConstant.imgSearchIcon,
                          backgroundColor: appTheme.white_A700,
                          borderColor: appTheme.gray_300,
                          borderRadius: 22.h,
                          contentPadding: EdgeInsets.only(
                            top: 8.h,
                            right: 42.h,
                            bottom: 8.h,
                            left: 20.h,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          top: 4.h,
                          left: 4.h,
                          right: 4.h,
                        ),
                        child: _buildTabBar(context),
                      ),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 4.h),
                          child: _buildTabBarView(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabBar(BuildContext context) {
    return BlocBuilder<ActivityOverviewBloc, ActivityOverviewState>(
      builder: (context, state) {
        return Row(
          children: [
            _buildTabItem(
              context,
              'All',
              state.selectedTabIndex == 0,
              () => context.read<ActivityOverviewBloc>().add(
                TabChangedEvent(tabIndex: 0),
              ),
            ),
            _buildTabItem(
              context,
              'Meetings',
              state.selectedTabIndex == 1,
              () => context.read<ActivityOverviewBloc>().add(
                TabChangedEvent(tabIndex: 1),
              ),
            ),
            _buildTabItem(
              context,
              'Song List',
              state.selectedTabIndex == 2,
              () => context.read<ActivityOverviewBloc>().add(
                TabChangedEvent(tabIndex: 2),
              ),
            ),
            _buildTabItem(
              context,
              'Design',
              state.selectedTabIndex == 3,
              () => context.read<ActivityOverviewBloc>().add(
                TabChangedEvent(tabIndex: 3),
              ),
            ),
            _buildTabItem(
              context,
              'UX',
              state.selectedTabIndex == 4,
              () => context.read<ActivityOverviewBloc>().add(
                TabChangedEvent(tabIndex: 4),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTabItem(
    BuildContext context,
    String title,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 2.h),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF2E6AFE) : appTheme.transparentCustom,
          borderRadius: BorderRadius.circular(10.h),
        ),
        child: Text(
          title,
          style: TextStyleHelper.instance.body12BoldAlmarai.copyWith(
            color: isSelected ? Color(0xFFFFFFFF) : appTheme.black_900,
            height: 1.17,
          ),
        ),
      ),
    );
  }

  Widget _buildTabBarView(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.only(top: 4.h),
        child: Column(
          children: [
            _buildHighPriorityCard(context),
            SizedBox(height: 4.h),
            _buildUpcomingEventsCard(context),
            SizedBox(height: 4.h),
            _buildMeetingEventCard(context),
            SizedBox(height: 6.h),
            _buildSongListsCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHighPriorityCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(10.h),
        boxShadow: [
          BoxShadow(
            color: appTheme.blackCustom.withAlpha(26),
            blurRadius: 4.h,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.h),
            decoration: BoxDecoration(
              color: appTheme.blue_A700,
              borderRadius: BorderRadius.circular(10.h),
            ),
            child: Text(
              'High Priority',
              style: TextStyleHelper.instance.body12BoldAlmarai.copyWith(
                color: appTheme.white_A700,
                height: 1.17,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Group 1 - Management',
            style: TextStyleHelper.instance.title16BoldAlmarai.copyWith(
              height: 1.13,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Group to manage the church seating and cleaning ...',
            style: TextStyleHelper.instance.body12RegularActor.copyWith(
              height: 1.25,
            ),
          ),
          SizedBox(height: 6.h),
          Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgFrame3715,
                height: 40.h,
                width: 112.h,
              ),
              SizedBox(width: 10.h),
              Text(
                '+ 2 people',
                style: TextStyleHelper.instance.body14RegularActor.copyWith(
                  height: 1.21,
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.h),
                decoration: BoxDecoration(
                  color: appTheme.black_900,
                  borderRadius: BorderRadius.circular(10.h),
                ),
                child: Text(
                  'Details',
                  style: TextStyleHelper.instance.body12BoldAlmarai.copyWith(
                    color: appTheme.white_A700,
                    height: 1.17,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingEventsCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.h, vertical: 16.h),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(10.h),
        boxShadow: [
          BoxShadow(
            color: appTheme.blackCustom.withAlpha(26),
            blurRadius: 4.h,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          Text(
            'Upcoming events of meeting',
            style: TextStyleHelper.instance.title16BoldAlmarai.copyWith(
              height: 1.13,
            ),
          ),
          Text(
            'Meetings which are coming up ',
            style: TextStyleHelper.instance.body12RegularActor.copyWith(
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingEventCard(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Text(
              '21',
              style: TextStyleHelper
                  .instance
                  .headline24MediumAlimamaFangYuanTiVF
                  .copyWith(height: 1.21),
            ),
            SizedBox(height: 4.h),
            Text(
              'Aug',
              style: TextStyleHelper.instance.body12SemiBoldAlimamaFangYuanTiVF
                  .copyWith(height: 1.25),
            ),
            Text(
              'Wed',
              style: TextStyleHelper.instance.label10MediumAlimamaFangYuanTiVF
                  .copyWith(height: 1.3),
            ),
          ],
        ),
        SizedBox(width: 38.h),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: appTheme.color330000, width: 1.h),
              ),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '11:00-12:00',
                            style: TextStyleHelper
                                .instance
                                .label10RegularAlimamaFangYuanTiVF
                                .copyWith(height: 1.3),
                          ),
                          Text(
                            'Business meeting with Sam',
                            style: TextStyleHelper
                                .instance
                                .body12MediumAlimamaFangYuanTiVF
                                .copyWith(height: 1),
                          ),
                        ],
                      ),
                    ),
                    CustomImageView(
                      imagePath: ImageConstant.imgMoreHoriz,
                      height: 20.h,
                      width: 20.h,
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.h,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: appTheme.red_400,
                        borderRadius: BorderRadius.circular(10.h),
                      ),
                      child: Text(
                        'Review',
                        style: TextStyleHelper
                            .instance
                            .label10MediumAlimamaFangYuanTiVF
                            .copyWith(color: appTheme.white_A700, height: 1.3),
                      ),
                    ),
                    CustomImageView(
                      imagePath: ImageConstant.imgFrame3725,
                      height: 32.h,
                      width: 58.h,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSongListsCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.h),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(10.h),
        boxShadow: [
          BoxShadow(
            color: appTheme.blackCustom.withAlpha(26),
            blurRadius: 4.h,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6.h,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 14.h, top: 8.h),
            child: Text(
              'Song lists',
              style: TextStyleHelper.instance.title16BoldAlmarai.copyWith(
                height: 1.13,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 14.h),
            child: Text(
              'List of songs for today',
              style: TextStyleHelper.instance.body12RegularActor.copyWith(
                height: 1.25,
              ),
            ),
          ),
          BlocBuilder<ActivityOverviewBloc, ActivityOverviewState>(
            builder: (context, state) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(width: 36.h),
                    ...state.activityOverviewModelObj?.songList
                            ?.map(
                              (songModel) => Padding(
                                padding: EdgeInsets.only(right: 8.h),
                                child: SongItemWidget(songItemModel: songModel),
                              ),
                            )
                            .toList() ??
                        [],
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
