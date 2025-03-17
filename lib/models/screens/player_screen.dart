// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:assignment_music/blocs/audio_bloc.dart';
// import 'package:assignment_music/blocs/audio_event.dart';
// import 'package:assignment_music/blocs/audio_state.dart';

// class PlayerScreen extends StatelessWidget {
//   final String audioUrl =
//       'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';

//   @override
//   Widget build(BuildContext context) {
//     context.read<AudioBloc>().add(LoadAudio(audioUrl));

//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Album Art
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(16),
//                 child: Image.asset(
//                   'assets/bg_images.jpg', // Add album cover image to assets
//                   fit: BoxFit.cover,
//                   height: 300,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Song Info
//             const Text(
//               'Instant Crush',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 4),
//             const Text(
//               'feat. Julian Casablancas',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Audio Visualizer (Static for now)
//             Container(
//               width: double.infinity,
//               height: 50,
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: CustomPaint(
//                 painter: WaveformPainter(),
//               ),
//             ),

//             const SizedBox(height: 10),

//             // Timer
//             const Text(
//               '2:49',
//               style: TextStyle(
//                 color: Colors.grey,
//                 fontSize: 14,
//               ),
//             ),

//             const SizedBox(height: 10),

//             // Play/Pause Button
//             BlocBuilder<AudioBloc, AudioState>(
//               builder: (context, state) {
//                 return GestureDetector(
//                   onTap: () {
//                     if (state is AudioPlaying) {
//                       context.read<AudioBloc>().add(PauseAudio());
//                     } else {
//                       context.read<AudioBloc>().add(PlayAudio());
//                     }
//                   },
//                   child: Container(
//                     width: 60,
//                     height: 60,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.2),
//                           spreadRadius: 2,
//                           blurRadius: 5,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Icon(
//                       state is AudioPlaying ? Icons.pause : Icons.play_arrow,
//                       color: Colors.black,
//                       size: 30,
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class WaveformPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.white
//       ..strokeWidth = 2
//       ..strokeCap = StrokeCap.round;

//     final double barWidth = 3;
//     final double spaceBetweenBars = 4;
//     final double maxHeight = size.height;

//     for (double i = 0; i < size.width; i += barWidth + spaceBetweenBars) {
//       final double barHeight = (maxHeight / 2) * (0.5 + (i % 10) / 10);
//       canvas.drawLine(
//         Offset(i, size.height / 2 - barHeight / 2),
//         Offset(i, size.height / 2 + barHeight / 2),
//         paint,
//       );
//     }
//   }

//   @override
//   bool shouldRepaint(WaveformPainter oldDelegate) => false;
// }
import 'package:assignment_music/models/widgets/wave.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment_music/blocs/audio_bloc.dart';
import 'package:assignment_music/blocs/audio_event.dart';
import 'package:assignment_music/blocs/audio_state.dart';

class PlayerScreen extends StatelessWidget {
  final String audioUrl =
      'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';

  @override
  Widget build(BuildContext context) {
    context.read<AudioBloc>().add(LoadAudio(audioUrl));

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Album Art
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/bg_images.jpg',
                  fit: BoxFit.cover,
                  height: 300,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Song Info
            const Text(
              'Instant Crush',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'feat. Julian Casablancas',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            // Audio Visualizer (Dynamic)
            Container(
              width: double.infinity,
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: BlocBuilder<AudioBloc, AudioState>(
                builder: (context, state) {
                  bool isPlaying = state is AudioPlaying;
                  return StreamBuilder<Duration>(
                    stream: context.read<AudioBloc>().positionStream,
                    builder: (context, snapshot) {
                      double progress =
                          (snapshot.data?.inMilliseconds ?? 0).toDouble();
                      return CustomPaint(
                        painter: WaveformPainter1(
                          progress: progress,
                          isPlaying: isPlaying,
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // Timer
            const Text(
              '2:49',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 10),

            // Play/Pause Button
            BlocBuilder<AudioBloc, AudioState>(
              builder: (context, state) {
                return GestureDetector(
                  onTap: () {
                    if (state is AudioPlaying) {
                      context.read<AudioBloc>().add(PauseAudio());
                    } else {
                      context.read<AudioBloc>().add(PlayAudio());
                    }
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      state is AudioPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.black,
                      size: 30,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
