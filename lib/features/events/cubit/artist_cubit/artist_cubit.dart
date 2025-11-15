import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/di/di.dart';
import '../../../../core/res/app_strings.dart';
import '../../../../models/artist/artist.dart';
import '../../../../services/event_service.dart';

part 'artist_state.dart';
part 'artist_cubit.freezed.dart';

class ArtistCubit extends Cubit<ArtistState> {
  ArtistCubit() : super(const ArtistState.initial());

  void loadArtists() async {
    emit(const ArtistState.loading());
    try {
      final artists = await getIt.get<EventService>().getArtists();
      emit(ArtistState.loaded(artists));
    } catch (e) {
      emit(const ArtistState.error(AppStrings.somethingWentWrong));
    }
  }
}
