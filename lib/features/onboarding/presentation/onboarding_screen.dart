import 'dart:math';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bloc/onboarding_question_bloc.dart';
import 'bloc/onboarding_question_event.dart';
import 'bloc/onboarding_question_state.dart';

class OnboardingQuestionScreen extends StatefulWidget {
  final List<int> selectedIds;

  const OnboardingQuestionScreen({super.key, required this.selectedIds});

  @override
  State<OnboardingQuestionScreen> createState() =>
      _OnboardingQuestionScreenState();
}

class _OnboardingQuestionScreenState extends State<OnboardingQuestionScreen> {
  final TextEditingController _answerController = TextEditingController();
  final random = Random();
  Timer? _waveformTimer;
  int _waveformKey = 0;
  String _submittedData = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _waveformTimer?.cancel();
    super.dispose();
  }

  void _startWaveformAnimation() {
    _waveformTimer?.cancel();
    _waveformTimer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      if (mounted) setState(() => _waveformKey++);
    });
  }

  void _stopWaveformAnimation() {
    _waveformTimer?.cancel();
    _waveformTimer = null;
  }

  Widget _waveform(bool recording) {
    if (recording && _waveformTimer == null) {
      _startWaveformAnimation();
    } else if (!recording && _waveformTimer != null) {
      _stopWaveformAnimation();
    }

    return Row(
      key: ValueKey(_waveformKey),
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(40, (i) {
        final height = recording
            ? random.nextDouble() * 40 + 10
            : 6 + (i % 5) * 3.0;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          margin: const EdgeInsets.symmetric(horizontal: 1.5),
          width: 3,
          height: height,
          decoration: BoxDecoration(
            color: recording ? Colors.redAccent : const Color(0xFF5961FF),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingQuestionBloc(),
      child: BlocListener<OnboardingQuestionBloc, OnboardingQuestionState>(
        listener: (context, state) {
          if (!state.isRecording) _stopWaveformAnimation();
        },
        child: BlocBuilder<OnboardingQuestionBloc, OnboardingQuestionState>(
          builder: (context, state) {
            final hasAudio = state.audioPath != null;
            final hasVideo = state.videoPath != null;

            return Scaffold(
              backgroundColor: Colors.black,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios),
                ),
              ),
              body: Align(
                alignment: AlignmentGeometry.bottomCenter,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Why do you want to host with us?',
                            style: GoogleFonts.arapey(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Tell us about your intent and what motivates you.',
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: _answerController,
                            maxLines: 6,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFF1A1A1A),
                              hintText: 'Start typing here...',
                              hintStyle: const TextStyle(color: Colors.grey),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 20),

                          if (state.isRecording) ...[
                            Text(
                              'Recording... ${state.seconds}s',
                              style: const TextStyle(color: Color(0xFF5961FF)),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(height: 50, child: _waveform(true)),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () => context
                                      .read<OnboardingQuestionBloc>()
                                      .add(StopAudioEvent(save: false)),
                                  icon: const Icon(
                                    Icons.cancel,
                                    color: Colors.white,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => context
                                      .read<OnboardingQuestionBloc>()
                                      .add(StopAudioEvent(save: true)),
                                  icon: const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ] else if (hasAudio) ...[
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1A1A),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.audiotrack,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 10),
                                  const Expanded(
                                    child: Text(
                                      'Audio Recorded',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => context
                                        .read<OnboardingQuestionBloc>()
                                        .add(DeleteAudioEvent()),
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Color(0xFF5961FF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],

                          if (hasAudio) const SizedBox(height: 10),

                          if (hasVideo)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1A1A),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Icon(
                                      Icons.videocam,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Text(
                                      'Video Recorded',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => context
                                        .read<OnboardingQuestionBloc>()
                                        .add(DeleteVideoEvent()),
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Color(0xFF5961FF),
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 20),

                          if (_submittedData.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1A1A),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                _submittedData,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              bottomNavigationBar: Container(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  bottom: MediaQuery.of(context).padding.bottom + 10,
                  top: 10,
                ),
                color: Colors.black,
                child: Row(
                  children: [
                    if (!(hasAudio && hasVideo))
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            if (!hasAudio)
                              IconButton(
                                icon: Icon(
                                  state.isRecording
                                      ? Icons.stop_circle_outlined
                                      : Icons.mic_none,
                                  color: state.isRecording
                                      ? const Color(0xFF5961FF)
                                      : Colors.white,
                                  size: 30,
                                ),
                                onPressed: state.isRecording
                                    ? () => context
                                          .read<OnboardingQuestionBloc>()
                                          .add(StopAudioEvent())
                                    : () => context
                                          .read<OnboardingQuestionBloc>()
                                          .add(StartAudioEvent()),
                              ),
                            if (!hasAudio && !hasVideo)
                              Container(
                                width: 1,
                                height: 35,
                                color: Colors.grey[800],
                              ),
                            if (!hasVideo)
                              IconButton(
                                icon: Icon(
                                  hasVideo
                                      ? Icons.videocam_off_outlined
                                      : Icons.videocam_outlined,
                                  color: hasVideo
                                      ? const Color(0xFF5961FF)
                                      : Colors.white,
                                  size: 30,
                                ),
                                onPressed: () => context
                                    .read<OnboardingQuestionBloc>()
                                    .add(RecordVideoEvent()),
                              ),
                          ],
                        ),
                      ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 45, 44, 44),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.6),
                              offset: const Offset(0, 2),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: () {
                            final payload =
                                'Payload:\nIDs: ${widget.selectedIds}\nText: ${_answerController.text}\nAudio: ${state.audioPath}\nVideo: ${state.videoPath}';
                            setState(() => _submittedData = payload);
                            context.read<OnboardingQuestionBloc>().add(
                              SubmitAnswerEvent(
                                selectedIds: widget.selectedIds,
                                text: _answerController.text,
                                audioPath: state.audioPath,
                                videoPath: state.videoPath,
                              ),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Submitted (check logs)'),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'Next',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(
                                Icons.arrow_forward_outlined,
                                color: Colors.white70,
                                size: 22,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
