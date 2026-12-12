// ignore_for_file: implementation_imports

import 'package:jaspr/dom.dart';
import 'package:jaspr/src/dom/styles/css.dart'
    show NestedStyleRule, StyleRuleResolve;
import 'package:jaspr/src/dom/styles/rules.dart'
    show
        BlockStyleRule,
        KeyframesStyleRule,
        LayerStyleRule,
        MediaStyleRule,
        SupportsStyleRule;

import '../../styles/rules.dart'
    show ContainerStyleRule, PropertyStyleRule, StartingStyleRule;

/// Removes formatting from structured CSS without rewriting selectors or values.
String compactStyleRule(StyleRule rule) => switch (rule) {
  NestedStyleRule() => rule.resolve('').map(compactStyleRule).join(),
  BlockStyleRule() =>
    '${rule.selector.selector}{${_declarations(rule.styles)}}',
  MediaStyleRule() => _group(
    MediaStyleRule(query: rule.query, styles: const []).toCss(),
    rule.styles,
  ),
  SupportsStyleRule() =>
    '@supports ${rule.condition}{${rule.styles.map(compactStyleRule).join()}}',
  LayerStyleRule() =>
    '@layer${rule.name == null ? '' : ' ${rule.name}'}'
        '{${rule.styles.map(compactStyleRule).join()}}',
  KeyframesStyleRule() =>
    '@keyframes ${rule.name}{'
        '${rule.styles.entries.map((entry) => '${entry.key}{${_declarations(entry.value)}}').join()}'
        '}',
  ContainerStyleRule() =>
    '@container ${rule.type}(${rule.query}) {'
        '${rule.styles.map(compactStyleRule).join()}}',
  PropertyStyleRule() =>
    '@property ${rule.name}{'
        "syntax:'${rule.syntax}';inherits:${rule.inherits};"
        '${rule.initialValue?.isNotEmpty == true ? 'initial-value:${rule.initialValue};' : ''}'
        '}',
  StartingStyleRule() =>
    '@starting-style{'
        '${compactStyleRule(css(rule.selector).styles(raw: rule.styles))}'
        '}',
  _ => rule.toCss(),
};

String _declarations(Styles styles) => styles.properties.entries
    .map((entry) => '${entry.key}:${entry.value};')
    .join();

String _group(String emptyGroup, List<StyleRule> children) {
  final header = emptyGroup
      .substring(0, emptyGroup.lastIndexOf('{'))
      .trimRight();

  return '$header{${children.map(compactStyleRule).join()}}';
}
