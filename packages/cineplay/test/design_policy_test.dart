import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all player packages stay free of retired native runtimes', () {
    final retired = RegExp(
      r'^\s*(?:fvp|cineplay_fvp|mdk)\s*:',
      multiLine: true,
    );
    for (final root in [
      '.',
      'example',
      '../cineplay_pip',
      '../cineplay_linux',
    ]) {
      expect(
        File('$root/pubspec.yaml').readAsStringSync(),
        isNot(matches(retired)),
        reason: root,
      );
      for (final file
          in Directory('$root/lib')
              .listSync(recursive: true)
              .whereType<File>()
              .where((f) => f.path.endsWith('.dart'))) {
        expect(
          file.readAsStringSync(),
          isNot(
            matches(
              RegExp(
                r'package:(?:cineplay_fvp|fvp|mdk)/|fvp_picture_in_picture',
              ),
            ),
          ),
          reason: file.path,
        );
      }
    }
  });

  test('package and example UI do not depend on Material or Cupertino', () {
    final roots = [Directory('lib'), Directory('example/lib')];
    final dartFiles = roots
        .expand(
          (root) => root
              .listSync(recursive: true)
              .whereType<File>()
              .where((file) => file.path.endsWith('.dart')),
        )
        .toList();

    expect(dartFiles, isNotEmpty);
    for (final file in dartFiles) {
      final source = file.readAsStringSync();
      expect(
        source,
        isNot(contains('package:flutter/material.dart')),
        reason: '${file.path} imports Material',
      );
      expect(
        source,
        isNot(contains('package:flutter/cupertino.dart')),
        reason: '${file.path} imports Cupertino',
      );
      expect(
        source,
        isNot(matches(RegExp(r'\b(?:Icons|CupertinoIcons)\.'))),
        reason: '${file.path} uses a built-in icon set',
      );
    }
  });
}
