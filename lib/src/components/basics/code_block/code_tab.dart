part of '../index.dart';

/// Tab content for [CodeBlock].
class CodeTab {
  /// Content displayed in the code block.
  final String content;

  /// Used as tab title and for language detection
  /// based on file extension (e.g. 'main.dart').
  final String? label;

  /// Explicit language override.
  ///
  /// This takes precedence over the language detected
  /// from [label] when both are provided.
  final CodeLanguage? language;

  /// One-based line numbers or inclusive ranges to highlight.
  ///
  /// Accepts entries such as `['4-8', '12']` or `['4,8,12']`.
  /// Invalid, reversed, and out-of-bounds ranges are ignored or clipped.
  final List<String> highlightLines;

  /// Creates an immutable snippet for [CodeBlock].
  const CodeTab({
    required this.content,
    this.label,
    this.language,
    this.highlightLines = const [],
  }) : assert(content != '', 'Content cannot be empty');

  /// Returns the label of the tab.
  String get displayLabel => label ?? language?.alias ?? 'Code';

  /// Resolves [highlightLines] to valid line numbers within this snippet.
  Set<int> get parsedHighlightLines => _parseLineRanges(highlightLines);

  /// Number of visible source lines, ignoring a final newline.
  int get lineCount {
    final lines = content
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .split('\n');

    return lines.length > 1 && lines.last.isEmpty
        ? lines.length - 1
        : lines.length;
  }

  /// Expands valid ranges without allocating beyond the source line count.
  Set<int> _parseLineRanges(List<String> input) {
    final result = <int>{};
    final count = lineCount;

    for (final part in input.expand((value) => value.split(','))) {
      final match = RegExp(r'^\s*(\d+)\s*(?:-\s*(\d+)\s*)?$').firstMatch(part);

      if (match == null) continue;

      final start = int.tryParse(match[1]!);
      final end = int.tryParse(match[2] ?? match[1]!);

      if (start == null || end == null || start < 1 || end < start) continue;

      for (var line = start; line <= end && line <= count; line++) {
        result.add(line);
      }
    }

    return Set.unmodifiable(result);
  }

  @override
  String toString() =>
      'CodeTab(content: $content, label: $label, '
      'language: $language, highlightLines: $highlightLines)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CodeTab &&
          runtimeType == other.runtimeType &&
          content == other.content &&
          label == other.label &&
          language == other.language &&
          listEquals(highlightLines, other.highlightLines);

  @override
  int get hashCode =>
      content.hashCode ^
      label.hashCode ^
      language.hashCode ^
      Object.hashAll(highlightLines);
}
