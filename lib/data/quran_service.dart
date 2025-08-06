import 'package:dio/dio.dart';
import '../models/ayah.dart';

class QuranService {
  final Dio _dio = Dio();

  Future<List<Ayah>> fetchAyahs(int surahNumber) async {
    final response =
        await _dio.get('https://api.alquran.cloud/v1/surah/$surahNumber/ar');

    final data = response.data['data']['ayahs'] as List;
    final List<Ayah> ayat = data.map((e) => Ayah.fromJson(e)).toList();

    return ayat;
  }
}
