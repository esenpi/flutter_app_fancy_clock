import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/clock/bloc/clock_bloc.dart';
import 'features/clock/screens/clock_screen.dart';

void main() {
  runApp(const PrimeClockApp());
}

class PrimeClockApp extends StatelessWidget {
  const PrimeClockApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prime Clock',
      theme: ThemeData.dark(),
      home: BlocProvider(
        create: (_) => ClockBloc()..add(ClockStarted()),
        child: const ClockScreen(),
      ),
    );
  }
}
