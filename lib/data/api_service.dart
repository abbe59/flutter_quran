// infrastructure/api/api_service.dart
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app/models/surah.dart';

@lazySingleton
class ApiService {
  final Dio _dio = Dio();

  Future<List<Surah>> getSurahs() async {
    final response = await _dio.get('https://api.alquran.cloud/v1/surah');
    final data = response.data;

    // تأكد أن response.data شكلها Map<String, dynamic> وتحتوي على 'data' التي هي قائمة السور
    final List<dynamic> surahsJson = data['data'];

    // تحويل كل عنصر في القائمة إلى نموذج Surah
    return surahsJson.map((json) => Surah.fromJson(json)).toList();
  }
}
