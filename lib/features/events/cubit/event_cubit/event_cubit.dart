import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/di/di.dart';
import '../../../../core/res/app_strings.dart';
import '../../../../models/event/event.dart';
import '../../../../services/event_service.dart';

part 'event_state.dart';
part 'event_cubit.freezed.dart';

class EventCubit extends Cubit<EventState> {
  EventCubit() : super(const EventState.initial());

  void loadEvents() async {
    emit(const EventState.loading());
    try {
      final events = await getIt.get<EventService>().getEvents();
      emit(EventState.loaded(events));
    } catch (e) {
      emit(const EventState.error(AppStrings.somethingWentWrong));
    }
  }
}
