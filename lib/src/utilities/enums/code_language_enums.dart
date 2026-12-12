part of 'index.dart';

/// 32 common code languages supported by the [highlight.js library](https://highlightjs.org/).
enum CodeLanguage {
  bash._('sh'),
  csharp._('cs'),
  css._('css'),
  dart._('dart'),
  dockerfile._('docker'),
  go._('golang'),
  html._('html'),
  java._('jsp'),
  javascript._('js'),
  json._('jsonc'),
  json5._('json5'),
  jsonc._('jsonc'),
  jsp._('jsp'),
  jsx._('jsx'),
  kotlin._('kt'),
  markdown._('md'),
  pgsql._('postgres'),
  php._('php'),
  postgresql._('postgresql'),
  python._('py'),
  ruby._('rb'),
  rust._('rs'),
  sh._('sh'),
  shell._('console'),
  sql._('sql'),
  swift._('swift'),
  tsx._('tsx'),
  typescript._('ts'),
  xhtml._('xhtml'),
  xml._('html'),
  yaml._('yml'),
  zsh._('zsh')
  ;

  final String alias;
  const CodeLanguage._(this.alias);

  /// Resolves a [CodeLanguage] from an enum [name]
  /// or [alias] string, returning `null` if no match exists.
  static CodeLanguage? fromAlias(String alias) {
    final normalized = alias.trim().toLowerCase();

    for (final lang in CodeLanguage.values) {
      if (lang.name == normalized) return lang;
    }

    for (final lang in CodeLanguage.values) {
      if (lang.alias == normalized) return lang;
    }

    return null;
  }
}
