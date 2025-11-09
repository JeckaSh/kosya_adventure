import 'package:flutter/material.dart';
import 'package:novel/novel.dart';

/// Utility providing [NovelOptions] for [Novel].
extension NovelUtils on Novel {
  /// Returns the [NovelOptions] to use in [Novel]s.
  static NovelOptions options({
    bool parallax = true,
    List<Widget Function(BuildContext)>? screen,
    DialogueOptions? dialogue,
  }) {
    return NovelOptions(
      background: const BackgroundOptions(directories: ['assets/background/']),
      image: const ImageOptions(directories: ['assets/image/']),
      sound: const SoundOptions(directories: ['assets/sound/']),
      dialogue: dialogue ?? const DialogueOptions(),
      character: const CharacterOptions(
        directories: ['assets/character/'],
        characters: [
          Character('Я', id: 'me', color: Colors.green),
          Character(
            'Кося',
            id: 'cat',
            color: Colors.lightBlue,
            // states: {
            //   'normal': CharacterState(
            //     FromAsset('vanilla.png'),
            //     scale: Offset(1.5, 1.5),
            //     position: Offset(0.0, 500.0),
            //     angle: 0,
            //     parallax: 0.1,
            //     depth: 300,
            //   ),
            // },
          ),
        ],
      ),
      voice: const VoiceOptions(directories: ['assets/voice/']),
      music: const MusicOptions(directories: ['assets/music/'], volume: 0.4),
      video: const VideoOptions(directories: ['assets/video/']),
      overlay: screen ?? overlay(),
      parallax: parallax ? const ParallaxOptions() : null,
    );
  }

  static List<Widget Function(BuildContext)> overlay() {
    return [
      // `Pause` button in top right.
      (context) {
        final NovelController c = NovelController.of(context);

        return Positioned(
          top: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 8, 8, 0),
            child: Row(
              children: [
                ElevatedButton.icon(
                  onPressed: c.pause,
                  label: const Text('Pause'),
                  icon: const Icon(Icons.pause),
                ),
              ],
            ),
          ),
        );
      },

      // Pause overlay.
      (context) {
        final NovelController c = NovelController.of(context);

        return AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: c.paused.value ? 1 : 0,
          child: IgnorePointer(
            ignoring: !c.paused.value,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withValues(alpha: .5),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Paused',
                      style: TextStyle(fontSize: 48, color: Colors.white),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: c.resume,
                      label: const Text('Resume'),
                      icon: const Icon(Icons.play_arrow),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: c.end,
                      label: const Text('Return to menu'),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ];
  }
}