// // import 'package:assignment_music/models/audio_resp.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:audioplayers/audioplayers.dart' as ap;

// // import 'audio_event.dart';
// // import 'audio_state.dart';

// // class AudioBloc extends Bloc<AudioEvent, AudioState> {
// //   final AudioRepository repository;
// //   final ap.AudioPlayer _audioPlayer = ap.AudioPlayer();

// //   AudioBloc(this.repository) : super(AudioInitial()) {
// // on<LoadAudio>((event, emit) async {
// //   emit(AudioLoading());
// //   try {
// //     await _audioPlayer.setSourceAsset('background_music.mp3');
// //     emit(AudioPaused());
// //   } catch (e) {
// //     emit(AudioError(e.toString()));
// //   }
// // });

// //     on<PlayAudio>((event, emit) async {
// //       await _audioPlayer.resume();
// //       emit(AudioPlaying());
// //     });

// //     on<PauseAudio>((event, emit) async {
// //       await _audioPlayer.pause();
// //       emit(AudioPaused());
// //     });
// //   }

// //   @override
// //   Future<void> close() {
// //     _audioPlayer.dispose();
// //     return super.close();
// //   }
// // }
// import 'package:assignment_music/models/audio_resp.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:audioplayers/audioplayers.dart' as ap;

// import 'audio_event.dart';
// import 'audio_state.dart';

// class AudioBloc extends Bloc<AudioEvent, AudioState> {
//   final AudioRepository repository;
//   final ap.AudioPlayer _audioPlayer = ap.AudioPlayer();

//   // ✅ Getter to expose the audio player
//   ap.AudioPlayer get audioPlayer => _audioPlayer;

//   AudioBloc(this.repository) : super(AudioInitial()) {
//     on<LoadAudio>((event, emit) async {
//       emit(AudioLoading());
//       try {
//         // ✅ Load audio asset (ensure it's added in pubspec.yaml)
//         await _audioPlayer.setSourceAsset('assets/background_music.mp3');
//         emit(AudioPaused());
//       } catch (e) {
//         emit(AudioError(e.toString()));
//       }
//     });

//     on<PlayAudio>((event, emit) async {
//       await _audioPlayer.resume();
//       emit(AudioPlaying());
//     });

//     on<PauseAudio>((event, emit) async {
//       await _audioPlayer.pause();
//       emit(AudioPaused());
//     });
//   }

//   @override
//   Future<void> close() {
//     _audioPlayer.dispose();
//     return super.close();
//   }
// }
import 'package:assignment_music/models/audio_resp.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart' as ap;

import 'audio_event.dart';
import 'audio_state.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState> {
  final ap.AudioPlayer _audioPlayer = ap.AudioPlayer();

  // ✅ Expose position stream
  Stream<Duration> get positionStream => _audioPlayer.onPositionChanged;

  AudioBloc(AudioRepository audioRepository) : super(AudioInitial()) {
    on<LoadAudio>((event, emit) async {
      emit(AudioLoading());
      try {
        // ✅ Load audio from URL
        await _audioPlayer.setSourceUrl(event.url);
        emit(AudioPaused());
      } catch (e) {
        emit(AudioError(e.toString()));
      }
    });

    on<PlayAudio>((event, emit) async {
      await _audioPlayer.resume();
      emit(AudioPlaying());
    });

    on<PauseAudio>((event, emit) async {
      await _audioPlayer.pause();
      emit(AudioPaused());
    });
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
