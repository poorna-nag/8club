import 'package:equatable/equatable.dart';

abstract class ExperienceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadExperiences extends ExperienceEvent {}

class ToggleSelection extends ExperienceEvent {
  final int id;
  ToggleSelection(this.id);
  @override
  List<Object?> get props => [id];
}

class UpdateText extends ExperienceEvent {
  final String text;
  UpdateText(this.text);
  @override
  List<Object?> get props => [text];
}