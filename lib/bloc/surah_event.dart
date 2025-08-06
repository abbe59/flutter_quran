import 'package:freezed_annotation/freezed_annotation.dart';

part 'surah_event.freezed.dart';

@freezed
class SurahEvent with _$SurahEvent {
  const factory SurahEvent.fetchSurahs() = _FetchSurahs;
}
