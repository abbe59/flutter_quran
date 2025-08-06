import 'package:hive/hive.dart';
import 'package:quran_app/models/surah.dart';

class SurahAdapter extends TypeAdapter<Surah> {
  @override
  final int typeId = 0;

  @override
  Surah read(BinaryReader reader) {
    final number = reader.readInt();
    final name = reader.readString();
    final ayahs = reader.readInt();
    return Surah(number: number, name: name, ayahs: ayahs);
  }

  @override
  void write(BinaryWriter writer, Surah obj) {
    writer.writeInt(obj.number);
    writer.writeString(obj.name);
    writer.writeInt(obj.ayahs);
  }
}
