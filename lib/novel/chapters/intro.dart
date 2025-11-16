import 'package:flutter/material.dart';
import 'package:kosya_novel/novel/utils/novel.dart';
import 'package:novel/novel.dart';

class IntroNovel extends StatelessWidget {
  const IntroNovel({super.key});
  
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text('Приключения Коси'),
      onTap: () {
        Novel.show(context: context, 
        options: NovelUtils.options(),
        scenario: [
          const CharacterLine('cat', 'normal'),
          //
          const DialogueLine('Привет!', by: 'cat'),
          const DialogueLine('Меня зовут Кося', by: 'cat'),
          const DialogueLine('И если в вашей квартире вдруг загремело, зазвенело или c грохотом упало что‑то хрупкое, скорее всего, это моя работа.', by: 'cat'),
          //
          const HideCharacterLine('cat'),
          BackgroundLine.asset('room_view1.jpg', wait: false),
          //
          const DialogueLine('Я — пушистый вихрь хаоса в уютной однокомнатной квартире, где живу вместе с моими людьми: Женей и Кристиной.', by: 'cat'),
          // показать Женю и Кристину
          const CharacterLine('jecka', 'normal', position: -0.25),
          //
          const DialogueLine('Они говорят что я "Демон, @#!%a и Стич из мультика', by: 'cat'),
          // скрыть Женю и Кристину
          const HideCharacterLine('jecka'),
          //
          const DialogueLine('И, кажется, это правда.', by: 'cat'),
          const DialogueLine('Я не специально, честно!', by: 'cat'),
          const DialogueLine('Просто жизнь такая увлекательная, а вокруг столько всего интересного, что невозможно устоять.', by: 'cat'),
          const DialogueLine('Мы живём втроём уже второй год, и за это время я успела:', by: 'cat'),
          const DialogueLine('Освоить искусство акробатики на всех полках, дверях и шкафах', by: 'cat'),
          //
          const DialogueLine('Проверить на прочность все кружки и вазы', by: 'cat'),
          //
          const DialogueLine('И уничтожить все цветы в доме и захватить подоконник', by: 'cat'), 
          //
          const DialogueLine('Но не думайте, что я только безобразничаю!', by: 'cat'),
          const DialogueLine('Вообще-то я очень милая...', by: 'cat'),
          const DialogueLine('Когда голодная и надо попросить еду', by: 'cat'),
          const DialogueLine('Или когда соскучилась, потому что хозяева вышли за дверь из квартиры и зачем-то там стоят весь день, а вечером заходят обратно и делают вид что устали', by: 'cat'),
          const DialogueLine('Вот мы с вами и познакомились, теперь можно и моих проказах рассказать...', by: 'cat'),
          //
          BackgroundLine.asset('cat_bed.jpg', wait: false),
          const CharacterLine('cat', 'sleep'),
          //
          const DialogueLine('Кося спала и никого не трогала.'),
          const DialogueLine('О! Кося спит.', by: 'jecka'),
          const DialogueLine('Можно спокойно в тишине поработать над новеллой.', by: 'jecka'),
          //
          const HideCharacterLine('cat'),
          BackgroundLine.asset('room_view2.jpg', wait: false),
          const CharacterLine('cat', 'normal_small'),
          //
          const DialogueLine('Сон как лапой сняло и Кося мнгновенно подскочила.'),
          const DialogueLine('Всмысле спокойно и в тишине поработать???', by: 'cat'),
          const DialogueLine('Такого удовольствия я ему позволить не могу...', by: 'cat'),
          const DialogueLine('Кося смотрела по сторонам и думала, что же ей разгромить в этот раз?'),
          const DialogueLine('Я придумала!', by: 'cat'),
          // сделать варианты развития событий
          const HideCharacterLine('cat'),
          const CharacterLine('cat', 'jump1'),
          //
          const DialogueLine('Щас как запрыгну!', by: 'cat'),
          //
          HideCharacterLine('cat'),
           WaitLine(Duration(milliseconds: 1000)),
          BackgroundLine.asset('tv_view.jpg'),
          const CharacterLine('cat', 'tv_view', position: 0.5),
          const CharacterLine('vaza', 'normal', position: -0.5),
          //
          const DialogueLine('Что это у нас тут?', by: 'cat'),
          const DialogueLine('Вазочка.', by: 'cat'),
          const DialogueLine('А что будет, если сделать вот так?', by: 'cat'),
          //
          HideCharacterLine('vaza'),
          HideCharacterLine('cat'),
          const CharacterLine('cat', 'punch'),
          //
          const DialogueLine('Кося взмахивает лапой.'),
          //
          HideCharacterLine('cat'),
          BackgroundLine.asset('room_view3.jpg', wait: false),
          WaitLine(Duration(milliseconds: 1000)),
          // звук разбившейся вазы
          const CharacterLine('vaza', 'broken'),
          //
          const DialogueLine('Миссия выполнена. Успешный успех!', by: 'cat'),
          //
          HideCharacterLine('vaza'),
          BackgroundLine.asset('room_view2.jpg', wait: false),
          const CharacterLine('jecka', 'angry', position: 0.5),
          //
          const DialogueLine('КОООООСЯ!', by: 'jecka'),
          const DialogueLine('Ну сколько можно уничтожать нашу квартиру?', by: 'jecka'),
          //
          HideCharacterLine('jecka'),
          const CharacterLine('jecka', 'tapok', position: 0.5),
          const CharacterLine('cat', 'scary', position: -0.5),
          //
          const DialogueLine('Ну всё, Кося, ты огребаешь!', by: 'jecka'),
          const DialogueLine('О нет, тапок!', by: 'cat'),
          const DialogueLine('Кажется, я слегка перестаралась...', by: 'cat'),
          const DialogueLine('Нужно срочно бежать!', by: 'cat'),
          //
          HideCharacterLine('jecka'),
          HideCharacterLine('cat'),
          const CharacterLine('jecka', 'tapok', position: -0.5),
          const CharacterLine('cat', 'scary', position: 0.5),
          WaitLine(Duration(milliseconds: 500)),
          //
          HideCharacterLine('jecka'),
          HideCharacterLine('cat'),
          const CharacterLine('jecka', 'tapok', position: 0.5),
          const CharacterLine('cat', 'scary', position: -0.5),
          WaitLine(Duration(milliseconds: 500)),
          //
          HideCharacterLine('jecka'),
          HideCharacterLine('cat'),
          BackgroundLine.asset('room_view1.jpg', wait: false),
          const CharacterLine('jecka', 'tapok', position: -0.5),
          const CharacterLine('cat', 'scary', position: 0.5),
          WaitLine(Duration(milliseconds: 500)),
          //
          const DialogueLine('А ну иди сюда!', by: 'jecka'),
          //
          HideCharacterLine('cat'),
          const CharacterLine('cat', 'scary_bed', position: 0.9),
          //
          const DialogueLine('Я всё равно поймаю тебя!', by: 'jecka'),
          const DialogueLine('Нужно срочно куда то спрятаться!', by: 'cat'),
          //
          HideCharacterLine('jecka'),
          HideCharacterLine('cat'),
          const CharacterLine('jecka', 'angry', position: 0.7),
          const CharacterLine('cat', 'jump1'),
          //
          const DialogueLine('Женя кинулся на Косю, но та ловко увернулась и прыгнула в сторону от него'),
          //
          HideCharacterLine('jecka'),
          HideCharacterLine('cat'),
          BackgroundLine.asset('window.jpg', wait: false),
          CharacterLine('cat', 'normal'),
          //
          const DialogueLine('Куда она подевалась?', by: 'jecka'),
          const DialogueLine('Здесь он точно меня не найдёт.', by: 'cat'),
          const DialogueLine('Да где же она? Пойду поищу на кухне...', by: 'jecka'),
          const DialogueLine('Я выйграла битву, но война ещё не окончена.', by: 'cat'),
          const DialogueLine('Сейчас я буду пережидать бурю и строить новые коварные планы.', by: 'cat'),
          const DialogueLine('Но об этом в следующий раз. До встречи, друзья!', by: 'cat')
        ]);
      },
    );
  }
}