import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'onboarding_question_event.dart';
import 'onboarding_question_state.dart';

class OnboardingQuestionBloc
    extends Bloc<OnboardingQuestionEvent, OnboardingQuestionState> {
  final picker = ImagePicker();
  Timer? _timer;

  OnboardingQuestionBloc() : super(const OnboardingQuestionState()) {
    on<StartAudioEvent>(_onStartAudio);
    on<StopAudioEvent>(_onStopAudio);
    on<RecordVideoEvent>(_onRecordVideo);
    on<DeleteAudioEvent>(_onDeleteAudio);
    on<DeleteVideoEvent>(_onDeleteVideo);
    on<SubmitAnswerEvent>(_onSubmitAnswer);
    on<_TickAudioTimer>(_onTickTimer);
  }

  Future<void> _onStartAudio(
    StartAudioEvent event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    _timer?.cancel();
    int seconds = 0;
    emit(state.copyWith(isRecording: true, seconds: 0, audioPath: null));

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      seconds++;
      add(_TickAudioTimer(seconds));
    });
  }

  void _onStopAudio(
    StopAudioEvent event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    _timer?.cancel();
    emit(
      state.copyWith(
        isRecording: false,
        audioPath: event.save
            ? 'audio_${DateTime.now().millisecondsSinceEpoch}.m4a'
            : null,
      ),
    );
  }

  Future<void> _onRecordVideo(
    RecordVideoEvent event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    try {
      final video = await picker.pickVideo(source: ImageSource.camera);
      if (video != null) emit(state.copyWith(videoPath: video.path));
    } catch (_) {}
  }

  void _onDeleteAudio(
    DeleteAudioEvent event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    _timer?.cancel();
    emit(
      state.copyWith(
        isRecording: false,
        seconds: 0,
        audioPath: null,
        clearAudioPath: true,
      ),
    );
  }

  void _onDeleteVideo(
    DeleteVideoEvent event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    emit(state.copyWith(videoPath: null, clearVideoPath: true));
  }

  void _onSubmitAnswer(
    SubmitAnswerEvent event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    print(
      'Final Payload: {'
      'ids: ${event.selectedIds}, '
      'text: ${event.text}, '
      'audio: ${event.audioPath}, '
      'video: ${event.videoPath}}',
    );
  }

  void _onTickTimer(
    _TickAudioTimer event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    emit(state.copyWith(seconds: event.seconds));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}

// Internal event for ticking timer
class _TickAudioTimer extends OnboardingQuestionEvent {
  final int seconds;
  _TickAudioTimer(this.seconds);
}
