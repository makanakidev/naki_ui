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

  /// Maximum height of the whole block,
  /// header included; the code scrolls inside it.
  final Dim? maxHeight;

  /// Theme token overrides for this CodeBlock and its descendants.
  ///
  /// A property of this CodeBlock that sets the same value takes precedence.
  final CodeBlockStyle? style;

  /// {@macro CodeBlock}
  CodeBlock({
    super.key,
    this.style,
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
    this.style,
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
      'packages/naki_ui/src/utilities/scripts/code_block/github-dark.min.css';
  static const _lightThemePath =
      'packages/naki_ui/src/utilities/scripts/code_block/github-light.min.css';
  static const _highlightScriptPath =
      'packages/naki_ui/src/utilities/scripts/code_block/hljs.min.js';

  int _selectedIndex = 0;

  // Invalidates pending highlighting and clipboard work when tabs change.
  int _revision = 0;

  // The selected tab's box inside the tab list, measured after each render.
  // Null until measured, so server-rendered and first frames keep the tab's
  // own background.
  ({double left, double width})? _indicator;

  // Off for the first placement and turned on by a tab switch, so the
  // indicator only slides between tabs and never in from the edge.
  bool _indicatorSlides = false;

  CodeTab get _activeTab => component.tabs[_selectedIndex];

  @override
  Future<VoidCallback?> afterRender(BuildContext context) async {
    if (component.tabs.isEmpty) return null;

    _measureIndicator();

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

  @override
  void initState() {
    super.initState();

    // Tab widths change once the web font replaces the fallback.
    if (kIsWeb) {
      document.fonts.ready.toDart.then((_) {
        if (mounted) _measureIndicator();
      });
    }
  }

  /// Moves the indicator under the selected tab.
  ///
  /// Measured from the DOM because tab widths follow their labels. Only
  /// rebuilds when the box changed, so the rebuild doesn't measure again.
  void _measureIndicator() {
    if (component.tabs.length < 2) return;

    final tab =
        document.getElementById('$_codeElementId-tab-$_selectedIndex')
            as HTMLElement?;
    if (tab == null) return;

    final box = (
      left: tab.offsetLeft.toDouble(),
      width: tab.offsetWidth.toDouble(),
    );

    if (box == _indicator) return;

    setState(() => _indicator = box);
  }

  /// Selects the tab at [index]. With [focus], also moves keyboard focus
  /// there, so the next arrow key counts from the newly selected tab.
  void _selectTab(int index, {bool focus = false}) {
    if (_selectedIndex != index) {
      setState(() {
        _selectedIndex = index;
        _indicatorSlides = true;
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
    final brightness = context.brightness;

    return StyleScope(
      id: 'naki.codeBlock',
      rules: BasicsStyles.codeBlock,
      child: NakiFragment([
        const Document.head(
          children: [
            link(id: 'cb-light', href: _lightThemePath, rel: 'stylesheet'),
            link(id: 'cb-dark', href: _darkThemePath, rel: 'stylesheet'),
          ],
        ),

        .element(
          tag: 'naki-codeblock',
          styles: Styles(
            raw: {
              ...?component.style?.props,
              'max-height': ?component.maxHeight?.cssText,
            },
          ),
          attributes: {if (kIsWeb) 'data-code-theme': ?brightness?.name},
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
            attributes: {
              'role': 'tablist',
              'aria-label': 'Code tabs',
              if (_indicator != null) 'data-indicator': '',
              if (_indicatorSlides) 'data-slides': '',
            },
            [
              _buildIndicator(),
              for (var i = 0; i < component.tabs.length; i++) _buildTab(i),
            ],
          )
        else
          span(classes: 'naki-codeblock__label', [
            .text(active.displayLabel),
          ]),

        if (component.allowCopy)
          Margin(
            margin: const EdgeInsets.only(right: Dim.px(6)),
            child: Icon(
              MaterialIcons.icon_content_copy,
              size: 20,
              color: context.subtitleColor,
              onTap: _copyToClipboard,
              semanticLabel: 'Copy code',
            ),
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
      styles: Styles(
        raw: {
          Tokens.current.fontFamily.name: Tokens.current.faceCode.css,
        },
      ),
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

  /// Builds the selected-tab background that slides between tabs.
  Component _buildIndicator() {
    final box = _indicator;

    return span(
      classes: 'naki-codeblock__indicator',
      attributes: const {'aria-hidden': 'true'},
      styles: Styles(
        raw: {
          if (box != null) 'width': '${box.width}px',
          if (box != null) 'transform': 'translateX(${box.left}px)',
        },
      ),
      const [],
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
    final existing =
        document.querySelector('script[src="$url"]') as HTMLScriptElement?;

    final script =
        existing ??
        (HTMLScriptElement()
          ..src = url
          ..async = true);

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

    if (existing == null) {
      try {
        document.head?.appendChild(script);
      } catch (_) {
        if (!ready.isCompleted) ready.complete(false);
      }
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
