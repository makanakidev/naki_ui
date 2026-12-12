@TestOn('vm')
library;

import 'dart:io';

import 'package:test/test.dart';

void main() {
  test(
    'invalid operations return safely with assertions disabled',
    () async {
      final result = await Process.run(Platform.resolvedExecutable, [
        'test/models/styles/fixtures/release_validation.dart',
      ]);

      expect(result.exitCode, 0, reason: '${result.stdout}\n${result.stderr}');
    },
    // A fresh VM must compile the full component library for this fixture.
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
