import 'package:equatable/equatable.dart';

abstract class OnboardingQuestionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartAudioEvent extends OnboardingQuestionEvent {}
class StopAudioEvent extends OnboardingQuestionEvent {
  final bool save;
  StopAudioEvent({this.save = true});
}

class RecordVideoEvent extends OnboardingQuestionEvent {}
class DeleteAudioEvent extends OnboardingQuestionEvent {}
class DeleteVideoEvent extends OnboardingQuestionEvent {}

class SubmitAnswerEvent extends OnboardingQuestionEvent {
  final List<int> selectedIds;
  final String? text;
  final String? audioPath;
  final String? videoPath;

  SubmitAnswerEvent({
    required this.selectedIds,
     this.text,
    this.audioPath,
    this.videoPath,
  });
}