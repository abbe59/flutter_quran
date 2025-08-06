import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:quran_app/bloc/surah_bloc.dart';
import 'package:quran_app/bloc/surah_event.dart';
import 'package:quran_app/data/ayah_adapter.dart';
import 'package:quran_app/data/surah_adapter.dart';
import 'package:quran_app/injection/injection.dart';
import 'package:quran_app/models/ayah.dart';
import 'package:quran_app/models/surah.dart';
import 'package:quran_app/view/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Hive setup
  await Hive.initFlutter();
  Hive.registerAdapter(SurahAdapter()); // ضروري
  Hive.registerAdapter(AyahAdapter());
  await Hive.openBox<Surah>('surahsBox');
  await Hive.openBox<Ayah>('ayahBox');

  // Inject dependencies
  await configureDependencies(); // إن كنت تستخدم injectable
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SurahBloc>()..add(const SurahEvent.fetchSurahs()),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}
