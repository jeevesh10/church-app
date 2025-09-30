import '../models/activity_overview_model.dart';
import '../../../core/app_export.dart';

part 'activity_overview_event.dart';
part 'activity_overview_state.dart';

class ActivityOverviewBloc
    extends Bloc<ActivityOverviewEvent, ActivityOverviewState> {
  ActivityOverviewBloc(ActivityOverviewState initialState)
    : super(initialState) {
    on<ActivityOverviewInitialEvent>(_onInitialize);
    on<TabChangedEvent>(_onTabChanged);
  }

  _onInitialize(
    ActivityOverviewInitialEvent event,
    Emitter<ActivityOverviewState> emit,
  ) async {
    emit(state.copyWith(selectedTabIndex: 0));
  }

  _onTabChanged(
    TabChangedEvent event,
    Emitter<ActivityOverviewState> emit,
  ) async {
    emit(state.copyWith(selectedTabIndex: event.tabIndex));
  }
}
