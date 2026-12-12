part of '../index.dart';

/// {@template CodeBlock}
/// A component for presenting code blocks with optional tabbing,
/// code highlighting, line numbers, and a copy button.
///
/// ### Example
/// ```dart
/// CodeBlock(
///   tabs: [
///     CodeTab(
///       content: 'print("Hello, World!")',
///       label: 'main.dart',
///     ),
///   ],
/// )
/// ```
/// {@endtemplate}
class CodeBlock extends StatefulComponent {
  /// List of code snippets to display.
  final List<CodeTab> tabs;

  /// Whether the code block should include a
  /// decorative line-number gutter.
  final bool showLineNumbers;

  /// Whether to expose the clipboard action.
  final bool allowCopy;

  /// Maximum height of the code block before it becomes scrollable.
  final Dim? maxHeight;

  /// {@macro CodeBlock}
  CodeBlock({
    super.key,
    required this.tabs,
    this.showLineNumbers = false,
    this.allowCopy = false,
    this.maxHeight,
  }) : assert(tabs.isNotEmpty, 'Provide at least one CodeTab.'),
       assert(
         tabs.every((t) => t.content.isNotEmpty),
         'CodeTab content cannot be empty.',
       );

  /// Creates a [CodeBlock] with a single snippet.
  ///
  /// ### Example
  /// ```dart
  /// CodeBlock.single(
  ///   content: 'print("Hello, World!")',
  ///   label: 'main.dart',
  ///   language: CodeLanguage.dart,
  ///   showLineNumbers: true,
  ///   allowCopy: true,
  /// )
  /// ```
  CodeBlock.single({
    super.key,
    required String content,
    String? label,
    CodeLanguage? language,
    List<String> highlightLines = const [],
    this.showLineNumbers = false,
    this.allowCopy = false,
    this.maxHeight,
  }) : assert(content.isNotEmpty, 'Code content cannot be empty.'),
       tabs = [
         CodeTab(
           content: content,
           label: label,
           language: language,
           highlightLines: highlightLines,
         ),
       ];

  @override
  State<CodeBlock> createState() => CodeBlockState();
}

class CodeBlockState extends State<CodeBlock>
    with NakiStatefulMixin<CodeBlock> {
  late final String _codeElementId = nakiDomId(context, 'codeblock');

  static const _darkThemePath =
      'packages/naki_ui/src/styles/code_block/github-dark.min.css';
  static const _lightThemePath =
      'packages/naki_ui/src/styles/code_block/github-light.min.css';
  static const _highlightScriptPath =
      'packages/naki_ui/src/styles/code_block/hljs.min.js';

  int _selectedIndex = 0;

  // Invalidates pending highlighting and clipboard work when tabs change.
  int _revision = 0;

  CodeTab get _activeTab => component.tabs[_selectedIndex];

  @override
  Future<VoidCallback?> afterRender(BuildContext context) async {
    if (component.tabs.isEmpty) return null;

    final revision = _revision;

    if (!await _loadCodeHighlighter(_highlightScriptPath)) return null;
    if (!mounted || revision != _revision) return null;

    final codeElement = document.getElementById(_codeElementId);
    if (codeElement != null && !codeElement.hasAttribute('data-highlighted')) {
      try {
        _highlightElement(codeElement);
      } catch (_) {}
    }

    return null;
  }

  @override
  void didUpdateComponent(covariant CodeBlock oldComponent) {
    super.didUpdateComponent(oldComponent);

    if (!listEquals(oldComponent.tabs, component.tabs)) {
      if (_selectedIndex >= component.tabs.length) _selectedIndex = 0;
      _revision++;
      refreshAfterRender();
    }
  }

  void _selectTab(int index, {bool focus = false}) {
    if (_selectedIndex != index) {
      setState(() {
        _selectedIndex = index;
        closeSnackbar();
        _revision++;
      });

      refreshAfterRender();
    }

    if (focus) {
      (document.getElementById('$_codeElementId-tab-$index') as HTMLElement?)
          ?.focus();
    }
  }

  /// Implements wrapping arrow navigation and Home/End tab selection.
  void _onTabKey(KeyboardEvent event, int index) {
    final last = component.tabs.length - 1;

    final next = switch (event.key) {
      'ArrowRight' => index == last ? 0 : index + 1,
      'ArrowLeft' => index == 0 ? last : index - 1,
      'Home' => 0,
      'End' => last,
      _ => null,
    };

    if (next == null) return;

    event.preventDefault();
    _selectTab(next, focus: true);
  }

  /// Prefers the explicit language, then infers it from the filename.
  String get _resolvedLanguage {
    final language =
        _activeTab.language ??
        CodeLanguage.fromAlias(_activeTab.label?.split('.').last ?? '');
    return language == null ? 'no-highlight' : 'language-${language.alias}';
  }

  Future<void> _copyToClipboard() async {
    final revision = _revision;
    final content = _activeTab.content;
    String status;

    try {
      await window.navigator.clipboard.writeText(content).toDart;
      status = 'Copied to clipboard!';
    } catch (_) {
      status = 'Unable to copy. Select the code and copy it manually.';
    }

    if (!mounted || revision != _revision) return;

    showSnackbar(
      context,
      Snackbar(
        content: NakiText(status),
        position: SnackbarPosition.top,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Component build(BuildContext context) {
    if (component.tabs.isEmpty) return const .empty();

    final active = _activeTab;
    final highlighted = active.parsedHighlightLines;
    final multiple = component.tabs.length > 1;

    return StyleScope(
      id: 'naki.codeBlock',
      rules: BasicsStyles.codeBlock,
      child: NakiFragment([
        const Document.head(
          children: [
            link(id: 'cdblk-light', href: _lightThemePath, rel: 'stylesheet'),
            link(id: 'cdblk-dark', href: _darkThemePath, rel: 'stylesheet'),
          ],
        ),

        .element(
          tag: 'naki-codeblock',
          attributes: {
            'data-code-theme': context.brightness == Brightness.dark
                ? 'dark'
                : 'light',
          },
          children: [
            _buildHeader(active, multiple),
            _buildPanel(active, highlighted, multiple),
          ],
        ),
      ]),
    );
  }

  /// Builds the tab strip or single-file label and the persistent copy action.
  Component _buildHeader(CodeTab active, bool multiple) {
    return div(
      classes: 'naki-codeblock__tab-group',
      [
        if (multiple)
          div(
            classes: 'naki-codeblock__tabs',
            attributes: const {
              'role': 'tablist',
              'aria-label': 'Code tabs',
            },
            [
              for (var i = 0; i < component.tabs.length; i++) _buildTab(i),
            ],
          )
        else
          span(classes: 'naki-codeblock__label', [
            .text(active.displayLabel),
          ]),

        if (component.allowCopy)
          Icon(
            MaterialIcons.icon_content_copy,
            size: 18,
            color: context.subtitleColor,
            onTap: _copyToClipboard,
            semanticLabel: 'Copy code',
          ),
      ],
    );
  }

  /// Builds the scrollable source, decorative gutter, and line highlights.
  Component _buildPanel(
    CodeTab active,
    Set<int> highlighted,
    bool multiple,
  ) {
    final panelId = '$_codeElementId-panel-$_selectedIndex';

    return div(
      id: panelId,
      classes: 'naki-codeblock__scroll',
      styles: Styles(raw: {'max-height': ?component.maxHeight?.cssText}),
      attributes: {
        'tabindex': '0',
        'role': multiple ? 'tabpanel' : 'region',
        if (multiple) 'aria-labelledby': '$_codeElementId-tab-$_selectedIndex',
        if (!multiple) 'aria-label': active.displayLabel,
      },
      [
        div(classes: 'naki-codeblock__container', [
          if (highlighted.isNotEmpty)
            div(
              classes: 'naki-codeblock__highlight',
              attributes: const {'aria-hidden': 'true'},
              [
                for (var i = 1; i <= active.lineCount; i++)
                  span(
                    classes: 'naki-codeblock__line',
                    attributes: {
                      if (highlighted.contains(i)) 'data-highlighted': '',
                    },
                    const [],
                  ),
              ],
            ),

          if (component.showLineNumbers)
            span(
              classes: 'naki-codeblock__line-num',
              attributes: const {'aria-hidden': 'true'},
              [
                for (var i = 1; i <= active.lineCount; i++) span([.text('$i')]),
              ],
            ),

          pre([
            code(
              key: ValueKey((
                active.content,
                _resolvedLanguage,
              )),
              id: _codeElementId,
              classes: _resolvedLanguage,
              [
                .text(
                  active.content
                      .replaceAll('\r\n', '\n')
                      .replaceAll('\r', '\n'),
                ),
              ],
            ),
          ]),
        ]),
      ],
    );
  }

  /// Builds a native tab button with roving keyboard focus.
  Component _buildTab(int index) {
    final selected = _selectedIndex == index;

    return Button.text(
      component.tabs[index].displayLabel,
      id: '$_codeElementId-tab-$index',
      classes: 'naki-codeblock__tab',
      attributes: {
        'role': 'tab',
        'aria-selected': '$selected',
        'aria-controls': '$_codeElementId-panel-$index',
        'tabindex': selected ? '0' : '-1',
        if (selected) 'data-selected': '',
      },
      onTap: () => _selectTab(index),
      events: Events(onKeyDown: (e) => _onTabKey(e, index)),
    );
  }
}

/// The highlight.js instance, if available.
@JS('hljs')
external JSObject? get _codeHighlighter;

@JS('hljs.highlightElement')
external void _highlightElement(Element element);

/// Shares in-flight script requests between CodeBlock instances.
final _codeHighlighterLoads = <String, Future<bool>>{};

/// Loads the browser highlighter with a timeout and retryable failure cleanup.
Future<bool> _loadCodeHighlighter(String url) {
  if (!kIsWeb) return Future.value(false);

  if (_codeHighlighter != null) return Future.value(true);

  return _codeHighlighterLoads.putIfAbsent(url, () async {
    final script = HTMLScriptElement()
      ..src = url
      ..async = true;

    final ready = Completer<bool>();

    final loaded = EventStreamProviders.loadEvent.forTarget(script).listen((_) {
      if (!ready.isCompleted) ready.complete(_codeHighlighter != null);
    });

    final failed = EventStreamProviders.errorEvent.forTarget(script).listen((
      _,
    ) {
      if (!ready.isCompleted) ready.complete(false);
    });

    final timeout = Timer(const Duration(seconds: 10), () {
      if (!ready.isCompleted) ready.complete(false);
    });

    try {
      document.head?.appendChild(script);
    } catch (_) {
      if (!ready.isCompleted) ready.complete(false);
    }

    final success = await ready.future;

    timeout.cancel();
    await loaded.cancel();
    await failed.cancel();

    if (!success) {
      script.remove();
      unawaited(_codeHighlighterLoads.remove(url));
    }

    return success;
  });
}
