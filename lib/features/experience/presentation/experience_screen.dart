import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hostspot/features/experience/presentation/experience_card.dart';
import 'bloc/experience_bloc.dart';
import 'bloc/experience_event.dart';
import 'bloc/experience_state.dart';
import '../../onboarding/presentation/onboarding_screen.dart';

class ExperienceScreen extends StatefulWidget {
  const ExperienceScreen({super.key});

  @override
  State<ExperienceScreen> createState() => _ExperienceScreenState();
}

class _ExperienceScreenState extends State<ExperienceScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: BlocConsumer<ExperienceBloc, ExperienceState>(
          listener: (context, state) {
            if (state is ExperienceLoaded &&
                _controller.text != state.descriptionText) {
              _controller.text = state.descriptionText;
            }
          },
          builder: (context, state) {
            if (state is ExperienceLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ExperienceLoaded) {
              final experiences = state.experiences;

              return LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    reverse: true,
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                'What kind of hotspots do you want to host?',
                                style: GoogleFonts.arapey(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 140,
                              child: ListView.separated(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (c, i) {
                                  final e = experiences[i];
                                  final selected = state.selectedIds.contains(
                                    e.id,
                                  );
                                  return ExperienceCard(
                                    model: e,
                                    isSelected: selected,
                                    onTap: () => context
                                        .read<ExperienceBloc>()
                                        .add(ToggleSelection(e.id)),
                                  );
                                },
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 12),
                                itemCount: experiences.length,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: TextField(
                                controller: _controller,
                                onChanged: (t) => context
                                    .read<ExperienceBloc>()
                                    .add(UpdateText(t)),
                                maxLength: 250,
                                maxLines: 5,
                                decoration: InputDecoration(
                                  hintText: 'Describe your perfect hotspot',
                                  filled: true,
                                  fillColor: const Color(0xFF121212),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 20,
                              ),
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
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () {
                                  final sel = state.selectedIds.toList();
                                  final txt = state.descriptionText;
                                  debugPrint('Selected experience ids: $sel');
                                  debugPrint('Text: $txt');
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => OnboardingQuestionScreen(
                                        selectedIds: sel,
                                      ),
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
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            } else if (state is ExperienceError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
