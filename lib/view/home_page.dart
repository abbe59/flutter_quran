import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/bloc/surah_bloc.dart';
import 'package:quran_app/bloc/surah_state.dart';
import 'package:quran_app/data/quran_service.dart';
import 'package:quran_app/view/ayahs_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'القرآن الكريم',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<SurahBloc, SurahState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text('مرحبًا بك')),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (surahs) => ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: surahs.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final surah = surahs[index];

                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  tileColor: Colors.white,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  title: Text(
                    surah.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  subtitle: Text(
                    '${surah.ayahs} آية',
                    style: TextStyle(color: Colors.grey.shade600),
                    textDirection: TextDirection.rtl,
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                  onTap: () async {
                    final ayahs = await QuranService().fetchAyahs(surah.number);

                    Navigator.push(
                      // ignore: use_build_context_synchronously
                      context,
                      MaterialPageRoute(
                        builder: (_) => AyahsPage(
                          ayahs: ayahs,
                          surahName: surah.name,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            error: (msg) => Center(child: Text('حدث خطأ: $msg')),
          );
        },
      ),
    );
  }
}
