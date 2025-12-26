import 'package:assignment_music/blocs/audio_bloc.dart';
import 'package:assignment_music/models/audio_resp.dart';
import 'package:assignment_music/models/screens/player_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AudioBloc(AudioRepository()),
      child: MaterialApp(
        title: 'MP3 Playertitle test1123456',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: PlayerScreen(),
      ),
    );
  }
}
