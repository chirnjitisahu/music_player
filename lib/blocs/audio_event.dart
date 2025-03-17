// abstract class AudioEvent {}

// class PlayAudio extends AudioEvent {}

// class PauseAudio extends AudioEvent {}

// class LoadAudio extends AudioEvent {
//   final String url;
//   LoadAudio(this.url);
// }
abstract class AudioEvent {}

class LoadAudio extends AudioEvent {
  final String url;
  LoadAudio(this.url);
}

class PlayAudio extends AudioEvent {}

class PauseAudio extends AudioEvent {}
