import 'package:jaspr/dom.dart';
import 'package:naki_ui/src/models/styles/index.dart' show StyleRegistry;
import 'package:test/test.dart';

List<StyleRule> _rules(String selector, String color) => [
  css(selector).styles(raw: {'color': color}),
];

void main() {
  test('shared registrations survive until their final owner releases', () {
    final registry = StyleRegistry();
    final first = registry.register('button', _rules('.button', 'red'));
    final second = registry.register('button', _rules('.button', 'red'));

    expect(registry.length, 1);
    expect(RegExp(r'\.button').allMatches(registry.css), hasLength(1));

    first!.release();
    first.release();

    expect(registry.css, contains('.button'));

    second!.release();

    expect(registry.length, 0);
    expect(registry.css, isEmpty);
  });

  test('priority and key determine cascade order, including updates', () {
    final registry = StyleRegistry();
    final z = registry.register('z', _rules('.z', 'red'));
    registry.register('a', _rules('.a', 'blue'));

    expect(registry.css.indexOf('.a'), lessThan(registry.css.indexOf('.z')));

    z!.update(_rules('.z', 'green'), priority: -1);

    expect(registry.css.indexOf('.z'), lessThan(registry.css.indexOf('.a')));
    expect(registry.css, contains('green'));
    expect(registry.css, isNot(contains('red')));
  });

  test('different keys deduplicate identical serialized rules', () {
    final registry = StyleRegistry();
    registry.register('a', _rules('.shared', 'red'));
    registry.register('b', _rules('.shared', 'red'));

    expect(RegExp(r'\.shared').allMatches(registry.css), hasLength(1));
  });

  test('conflicting owners cannot silently replace shared styles', () {
    final registry = StyleRegistry();
    final first = registry.register('shared', _rules('.shared', 'red'));
    registry.register('shared', _rules('.shared', 'red'));

    expect(
      () => registry.register('shared', _rules('.shared', 'blue')),
      throwsA(isA<AssertionError>()),
    );
    expect(
      () => first!.update(_rules('.shared', 'blue')),
      throwsA(isA<AssertionError>()),
    );
    expect(registry.css, contains('red'));
  });

  test('invalid keys and released handles assert without changing CSS', () {
    final registry = StyleRegistry();

    expect(
      () => registry.register('', _rules('.probe', 'red')),
      throwsA(isA<AssertionError>()),
    );
    expect(registry.length, 0);

    final handle = registry.register('probe', _rules('.probe', 'red'))!;
    handle.release();

    expect(
      () => handle.update(_rules('.probe', 'blue')),
      throwsA(isA<AssertionError>()),
    );
    expect(registry.css, isEmpty);
  });

  test('notifications are batched and disposal cancels pending work', () async {
    final registry = StyleRegistry();
    var notifications = 0;
    registry.addListener(() => notifications++);
    registry.register('a', _rules('.a', 'red'));
    registry.register('b', _rules('.b', 'blue'));

    expect(notifications, 0);
    await Future<void>.delayed(Duration.zero);
    expect(notifications, 1);

    final handle = registry.register('c', _rules('.c', 'green'));
    registry.dispose();
    handle!.release();
    await Future<void>.delayed(Duration.zero);

    expect(notifications, 1);
    expect(registry.css, isEmpty);
    expect(
      () => registry.register('late', _rules('.late', 'red')),
      throwsA(isA<AssertionError>()),
    );
  });
}
