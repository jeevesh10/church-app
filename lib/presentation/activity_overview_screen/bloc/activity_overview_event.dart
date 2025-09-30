part of 'activity_overview_bloc.dart';

abstract class ActivityOverviewEvent extends Equatable {
  ActivityOverviewEvent();

  @override
  List<Object?> get props => [];
}

class ActivityOverviewInitialEvent extends ActivityOverviewEvent {}

class TabChangedEvent extends ActivityOverviewEvent {
  final int tabIndex;

  TabChangedEvent({required this.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}
