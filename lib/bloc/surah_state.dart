import 'package:freezed_annotation/freezed_annotation.dart';
import '../models/surah.dart';

part 'surah_state.freezed.dart';

@freezed
class SurahState with _$SurahState {
  const factory SurahState.initial() = _Initial;
  const factory SurahState.loading() = _Loading;
  const factory SurahState.loaded(List<Surah> surahs) = _Loaded;
  const factory SurahState.error(String message) = _Error;
}
