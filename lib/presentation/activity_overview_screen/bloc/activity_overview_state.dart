part of 'activity_overview_bloc.dart';

class ActivityOverviewState extends Equatable {
  final ActivityOverviewModel? activityOverviewModelObj;
  final int selectedTabIndex;

  ActivityOverviewState({
    this.activityOverviewModelObj,
    this.selectedTabIndex = 0,
  });

  @override
  List<Object?> get props => [activityOverviewModelObj, selectedTabIndex];

  ActivityOverviewState copyWith({
    ActivityOverviewModel? activityOverviewModelObj,
    int? selectedTabIndex,
  }) {
    return ActivityOverviewState(
      activityOverviewModelObj:
          activityOverviewModelObj ?? this.activityOverviewModelObj,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }
}
