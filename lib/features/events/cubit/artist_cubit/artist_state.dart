part of 'artist_cubit.dart';

@freezed
sealed class ArtistState with _$ArtistState {
  const factory ArtistState.initial() = ArtistInitial;
  const factory ArtistState.loading() = ArtistLoading;
  const factory ArtistState.loaded(List<Artist> artists) = ArtistLoaded;
  const factory ArtistState.error(String message) = ArtistError;
}
