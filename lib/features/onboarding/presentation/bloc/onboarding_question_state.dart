import 'package:equatable/equatable.dart';

class OnboardingQuestionState extends Equatable {
  final bool isRecording;
  final int seconds;
  final String? audioPath;
  final String? videoPath;

  const OnboardingQuestionState({
    this.isRecording = false,
    this.seconds = 0,
    this.audioPath,
    this.videoPath,
  });

  OnboardingQuestionState copyWith({
    bool? isRecording,
    int? seconds,
    String? audioPath,
    bool clearAudioPath = false,
    String? videoPath,
    bool clearVideoPath = false,
  }) {
    return OnboardingQuestionState(
      isRecording: isRecording ?? this.isRecording,
      seconds: seconds ?? this.seconds,
      audioPath: clearAudioPath ? null : (audioPath ?? this.audioPath),
      videoPath: clearVideoPath ? null : (videoPath ?? this.videoPath),
    );
  }

  @override
  List<Object?> get props => [isRecording, seconds, audioPath, videoPath];
}