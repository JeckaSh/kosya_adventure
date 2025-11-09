import 'package:flutter/material.dart';
import 'package:kosya_novel/novel/utils/novel.dart';
import 'package:novel/novel.dart';

import 'package:novel/novel.dart';

class IntroNovel extends StatelessWidget {
  const IntroNovel({super.key});
  
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text('Start Novel'),
      onTap: () {
        Novel.show(context: context, 
        options: NovelUtils.options(),
        scenario: [
          // показать Косю
          const DialogueLine('Привет!', by: 'cat'),
          const DialogueLine('Меня зовут Кося', by: 'cat'),
          const DialogueLine('И если в вашей квартире вдруг загремело, зазвенело или c грохотом упало что‑то хрупкое, скорее всего, это моя работа.', by: 'cat'),
          const DialogueLine('Я — пушистый вихрь хаоса в уютной однокомнатной квартире, где живу вместе с моими людьми: Женей и Кристиной.', by: 'cat'),
          // скрыть Косю
          // показать Женю и Кристину
          const DialogueLine('Они говорят что я "Демон, @#!%a и Стич из мультика', by: 'cat'),
        ]);
      },
    );
  }
}