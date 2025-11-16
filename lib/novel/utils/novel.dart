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
          Character(
            'Женя', 
            id: 'jecka', 
            color: Colors.green,
            states: {
                'normal': CharacterState(
                FromAsset('jecka_idle.png'),
                scale: Offset(1.2, 1.2),
                position: Offset(0.0, 100.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'angry': CharacterState(
                FromAsset('jecka_angry.png'),
                scale: Offset(1.0, 1.0),
                position: Offset(0.0, 100.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'tapok': CharacterState(
                FromAsset('jecka_tapok.png'),
                scale: Offset(1.0, 1.0),
                position: Offset(0.0, 100.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              },),
            //   Character(
            // 'Кристина', 
            // id: 'kristina', 
            // color: Colors.pink,
            // states: {
            //     'normal': CharacterState(
            //     FromAsset('path.png'),
            //     scale: Offset(1.0, 1.0),
            //     position: Offset(0.0, 100.0),
            //     angle: 0,
            //     parallax: 0.1,
            //     depth: 300,
            //   ),
            //   },),
          Character(
            'Кося',
            id: 'cat',
            color: Colors.lightBlue,
            states: {
              'normal': CharacterState(
                FromAsset('cat_idle.png'),
                scale: Offset(0.7, 0.7),
                position: Offset(0.0, 0.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'normal_small': CharacterState(
                FromAsset('cat_idle.png'),
                scale: Offset(0.4, 0.4),
                position: Offset(0.0, -50.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
               'tv_view': CharacterState(
                FromAsset('cat_idle.png'),
                scale: Offset(0.4, 0.4),
                position: Offset(0.0, -540.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'punch': CharacterState(
                FromAsset('cat_punch.png'),
                scale: Offset(0.7, 0.7),
                position: Offset(0.0, 0.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'sleep': CharacterState(
                FromAsset('cat_sleep.png'),
                scale: Offset(0.7, 0.7),
                position: Offset(0.0, 0.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'jump1': CharacterState(
                FromAsset('cat_jump1.png'),
                scale: Offset(0.7, 0.7),
                position: Offset(0.0, -100.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'jump2': CharacterState(
                FromAsset('cat_jump2.png'),
                scale: Offset(0.7, 0.7),
                position: Offset(0.0, -100.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'scary': CharacterState(
                FromAsset('cat_scary.png'),
                scale: Offset(0.4, 0.4),
                position: Offset(0.0, 0.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'scary_bed': CharacterState(
                FromAsset('cat_scary.png'),
                scale: Offset(0.3, 0.3),
                position: Offset(0.0, -300.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
            },
          ),
          Character(
            'Ваза', 
            id: 'vaza', 
            color: Colors.green,
            states: {
                'normal': CharacterState(
                FromAsset('vaza.png'),
                scale: Offset(0.4, 0.4),
                position: Offset(0.0, -520.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              'broken': CharacterState(
                FromAsset('broken_vaza.png'),
                scale: Offset(0.4, 0.4),
                position: Offset(0.0, -300.0),
                angle: 0,
                parallax: 0.1,
                depth: 300,
              ),
              },),
        ],
      ),
      voice: const VoiceOptions(directories: ['assets/voice/']),
      music: const MusicOptions(directories: ['assets/music/'], volume: 0.4),
      video: const VideoOptions(directories: ['assets/video/']),
      overlay: screen ?? overlay(),
      parallax: parallax ? const ParallaxOptions(enabled: false) : null,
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
                  label: const Text('Пауза'),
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
                      'На паузе',
                      style: TextStyle(fontSize: 48, color: Colors.white),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: c.resume,
                      label: const Text('Возобновить'),
                      icon: const Icon(Icons.play_arrow),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: c.end,
                      label: const Text('Вернуться в меню'),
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