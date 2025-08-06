import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'surah.freezed.dart';
part 'surah.g.dart';

@freezed
@HiveType(typeId: 0)
class Surah with _$Surah {
  const factory Surah({
    @HiveField(0) required int number,
    @HiveField(1) required String name,
    @JsonKey(name: 'numberOfAyahs') @HiveField(2) required int ayahs,
  }) = _Surah;

  factory Surah.fromJson(Map<String, dynamic> json) => _$SurahFromJson(json);
}
