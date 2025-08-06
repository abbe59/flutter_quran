import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'ayah.freezed.dart';
part 'ayah.g.dart';

@freezed
@HiveType(typeId: 1)
class Ayah with _$Ayah {
  const factory Ayah({
    @HiveField(0) required int number,
    @HiveField(1) required int numberInSurah,
    @HiveField(2) required String text,
  }) = _Ayah;

  factory Ayah.fromJson(Map<String, dynamic> json) => _$AyahFromJson(json);
}
