import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hostspot/core/api_service.dart';
import 'package:hostspot/features/experience/data/experience.dart';
import 'experience_event.dart';
import 'experience_state.dart';

class ExperienceBloc extends Bloc<ExperienceEvent, ExperienceState> {
  final ApiService api;

  ExperienceBloc(this.api) : super(ExperienceLoading()) {
    on<LoadExperiences>(_handleLoadExperiences);
    on<ToggleSelection>(_handleToggleSelection);
    on<UpdateText>(_handleUpdateText);
  }

  Future<void> _handleLoadExperiences(
    LoadExperiences event,
    Emitter<ExperienceState> emit,
  ) async {
    emit(ExperienceLoading());
    try {
      final raw = await api.fetchExperiences();
      final list = raw.map((e) => ExperienceModel.fromJson(e)).toList();
      emit(
        ExperienceLoaded(
          experiences: list,
          selectedIds: <int>{},
          descriptionText: '',
        ),
      );
    } catch (e) {
      emit(ExperienceError(e.toString()));
    }
  }

  void _handleToggleSelection(
    ToggleSelection event,
    Emitter<ExperienceState> emit,
  ) {
    final s = state;
    if (s is ExperienceLoaded) {
      final current = Set<int>.from(s.selectedIds);
      if (current.contains(event.id)) {
        current.remove(event.id);
      } else {
        current.add(event.id);
      }
      emit(
        s.copyWith(selectedIds: current, descriptionText: s.descriptionText),
      );
    }
  }

  void _handleUpdateText(UpdateText event, Emitter<ExperienceState> emit) {
    final s = state;
    if (s is ExperienceLoaded) {
      emit(s.copyWith(descriptionText: event.text, selectedIds: s.selectedIds));
    }
  }
}
