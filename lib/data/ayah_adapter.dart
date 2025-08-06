import 'package:hive/hive.dart';
import 'package:quran_app/models/ayah.dart';

class AyahAdapter extends TypeAdapter<Ayah> {
  @override
  final int typeId = 1;

  @override
  Ayah read(BinaryReader reader) {
    final number = reader.readInt();
    final numberInSurah = reader.readInt();
    final text = reader.readString();
    return Ayah(number: number, numberInSurah: numberInSurah, text: text);
  }

  @override
  void write(BinaryWriter writer, Ayah obj) {
    writer.writeInt(obj.number);
    writer.writeInt(obj.numberInSurah);
    writer.writeString(obj.text);
  }
}
