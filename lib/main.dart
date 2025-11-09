import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hostspot/core/api_service.dart';
import 'package:hostspot/features/experience/presentation/bloc/experience_bloc.dart';
import 'package:hostspot/features/experience/presentation/bloc/experience_event.dart';
import 'package:hostspot/features/experience/presentation/experience_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ExperienceBloc(api)..add(LoadExperiences()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Hotspot Onboarding',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: const Color(0xFF0C0C0D),
          primaryColor: Colors.white,
        ),
        home: const ExperienceScreen(),
      ),
    );
  }
}
