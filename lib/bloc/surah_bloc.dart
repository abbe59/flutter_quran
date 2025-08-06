import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'surah_event.dart';
import 'surah_state.dart';
import '../data/api_service.dart';
import '../models/surah.dart';

@injectable
class SurahBloc extends Bloc<SurahEvent, SurahState> {
  final ApiService apiService;

  SurahBloc(this.apiService) : super(const SurahState.initial()) {
    on<SurahEvent>((event, emit) async {
      await event.when(
        fetchSurahs: () async {
          emit(const SurahState.loading());
          try {
            final List<Surah> surahs = await apiService.getSurahs();
            emit(SurahState.loaded(surahs));
          } catch (e) {
            emit(SurahState.error(e.toString()));
          }
        },
      );
    });
  }
}
