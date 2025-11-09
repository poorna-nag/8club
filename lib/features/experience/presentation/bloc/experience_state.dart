import 'package:equatable/equatable.dart';
import 'package:hostspot/features/experience/data/experience.dart';

abstract class ExperienceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ExperienceLoading extends ExperienceState {}

class ExperienceLoaded extends ExperienceState {
  final List<ExperienceModel> experiences;
  final Set<int> selectedIds;
  final String descriptionText;

  ExperienceLoaded({
    required this.experiences,
    required this.selectedIds,
    required this.descriptionText,
  });

  ExperienceLoaded copyWith({
    List<ExperienceModel>? experiences,
    Set<int>? selectedIds,
    String? descriptionText,
  }) {
    return ExperienceLoaded(
      experiences: experiences ?? this.experiences,
      selectedIds: selectedIds ?? this.selectedIds,
      descriptionText: descriptionText ?? this.descriptionText,
    );
  }

  @override
  List<Object?> get props => [experiences, selectedIds, descriptionText];
}

class ExperienceError extends ExperienceState {
  final String message;
  ExperienceError(this.message);
  @override
  List<Object?> get props => [message];
}