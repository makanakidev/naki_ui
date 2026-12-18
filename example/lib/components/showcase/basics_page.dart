import 'package:jaspr/dom.dart' hide Padding, Position;
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import 'showcase.dart';

/// Button, RichText, Icon, Spinner, Banner and CodeBlock.
class BasicsPage extends StatefulComponent {
  const BasicsPage({super.key});

  @override
  State<BasicsPage> createState() => _BasicsPageState();
}

class _BasicsPageState extends State<BasicsPage> {
  bool _showBanner = true;
  bool _btnDisabled = false;

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  @override
  Component build(BuildContext context) {
    return ShowcasePage(
      groups: [
        ShowcaseGroup(
          title: 'Basics',
          subtitle: 'The widgets every screen starts with.',
          demos: [
            Demo(
              name: 'Button',
              child: NakiFragment([
                Button.text(
                  _btnDisabled
                      ? 'Restore buttons state'
                      : 'Toggle buttons state',
                  style: const ButtonStyle(width: Dim.fitContent),
                  onTap: () => setState(() => _btnDisabled = !_btnDisabled),
                ),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Button.filled(
                      context.primaryColor,
                      foregroundColor: Colors.white,
                      child: const NakiText('Filled'),
                      disabled: _btnDisabled,
                      animateOnTap: true,
                    ),
                    Button.outlined(
                      BorderData(
                        color: context.primaryColor,
                        width: const Dim.px(2),
                      ),
                      backgroundColor: Colors.transparent,
                      foregroundColor: context.primaryColor,
                      child: const NakiText('Outlined'),
                      disabled: _btnDisabled,
                    ),
                    Button.text(
                      'Text',
                      foregroundColor: context.primaryColor,
                      backgroundColor: Colors.transparent,
                      disabled: _btnDisabled,
                      animateOnTap: true,
                      hoverColor: Color.currentColor.withOpacity(0.1),
                    ),
                    Button.iconText(
                      icon: MaterialIcons.icon_round_add,
                      text: 'With icon',
                      iconSize: 18,
                      iconPosition: Position.left,
                      disabled: _btnDisabled,
                    ),
                    Button.icon(
                      MaterialIcons.icon_round_favorite,
                      border: const BorderData.only(
                        radius: BorderRadiusData.circular,
                      ),
                      semanticLabel: 'Favorite',
                      disabled: _btnDisabled,
                      animateOnTap: true,
                    ),
                  ],
                ),
              ]),
            ),
            Demo(
              name: 'RichText',
              child: RichText(
                text: TextSpan(
                  text: 'Compose ',
                  style: TextStyle(color: context.subtitleColor),
                  children: [
                    TextSpan(
                      text: 'styled spans',
                      style: TextStyle(
                        color: context.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const TextSpan(text: ' just like in Flutter.'),
                  ],
                ),
              ),
            ),
            Demo(
              name: 'Icon',
              child: Row(
                spacing: 16,
                children: [
                  Icon(
                    MaterialIcons.icon_round_star,
                    size: 28,
                    color: context.primaryColor,
                  ),
                  const Icon(
                    MaterialIcons.icon_round_check_circle,
                    size: 28,
                    color: Color('#10b981'),
                  ),
                  const Icon(
                    MaterialIcons.icon_round_favorite,
                    size: 28,
                    color: Color('#ef4444'),
                  ),
                  const Icon(
                    MaterialIcons.icon_round_notifications,
                    size: 28,
                    color: Color('#f59e0b'),
                  ),
                ],
              ),
            ),
            const Demo(
              name: 'Spinner',
              child: Row(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Spinner(size: Dim.px(32)),
                  Spinner.ios(size: Dim.px(32)),
                  Spinner.glass(size: Dim.px(32)),
                ],
              ),
            ),
            Demo(
              name: 'CodeBlock — tabs and copying',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.normal,
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  const NakiText(
                    'Switch files, then copy the active snippet. Use the arrow keys, '
                    'Home, and End while a tab is focused. This block follows the app '
                    'theme.',
                  ),
                  _codeBlockDemo(),
                ],
              ),
            ),
            Demo(
              name: 'CodeBlock — highlighted lines',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.normal,
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  const NakiText(
                    'Lines 2–3 and 6 are highlighted. Copying includes only the source, '
                    'without line numbers.',
                  ),
                  CodeBlock.single(
                    label: 'greeting.dart',
                    content: _codeBlockDart,
                    highlightLines: const ['2-3', '6'],
                    showLineNumbers: true,
                    allowCopy: true,
                  ),
                ],
              ),
            ),
            Demo(
              name: 'CodeBlock — light and dark themes',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.normal,
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  const NakiText(
                    'These local themes stay light and dark regardless of the app theme. '
                    'Long lines scroll inside each block.',
                  ),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final mode in [ThemeMode.light, ThemeMode.dark])
                        Container(
                          constraints: const SizeConstraints(
                            minWidth: Dim.zero,
                          ),
                          decoration: const BoxDecoration(
                            flex: FlexData(
                              grow: 1,
                              shrink: 0,
                              basis: Dim.px(247),
                            ),
                          ),
                          child: NakiThemeProvider(
                            mode: mode,
                            builder: (_) => Column(
                              crossAxisAlignment: CrossAxisAlignment.normal,
                              mainAxisSize: MainAxisSize.min,
                              spacing: 8,
                              children: [
                                NakiText(
                                  mode == ThemeMode.light ? 'Light' : 'Dark',
                                ),
                                _codeBlockDemo(),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Demo(
              name: 'Banner',
              child: _showBanner
                  ? Banner(
                      severity: BannerType.info,
                      icon: const Icon(MaterialIcons.icon_round_info),
                      primary: const NakiText('Update available'),
                      secondary: const NakiText(
                        'Version 2.0 brings faster startup and offline sync.',
                      ),
                      dismissible: true,
                      onClose: () => setState(() => _showBanner = false),
                      actions: [
                        Button.text(
                          'Later',
                          foregroundColor: context.primaryColor,
                          backgroundColor: Colors.transparent,
                          onTap: () => setState(() => _showBanner = false),
                        ),
                        Button.text('Update now'),
                      ],
                    )
                  : Button.text(
                      'Show banner',
                      style: const ButtonStyle(width: Dim.fitContent),
                      onTap: () => setState(() => _showBanner = true),
                    ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Shared source for comparing palettes, line alignment, and clipboard output.
const _codeBlockDart = r'''String greet(String name) {
  final message = 'Hello, $name!';
  return message;
}

void main() {
  print(greet('Naki UI'));
}
''';

/// Builds the same tabbed example for the app theme and local theme previews.
CodeBlock _codeBlockDemo() => CodeBlock(
  showLineNumbers: true,
  allowCopy: true,
  tabs: const [
    CodeTab(
      label: 'main.dart',
      content: _codeBlockDart,
      highlightLines: ['2-3'],
    ),
    CodeTab(
      label: 'settings.json',
      content: '''{
  "name": "Naki UI",
  "features": ["tabs", "line highlighting", "clipboard copying", "local light and dark themes"]
}
''',
      highlightLines: ['3'],
    ),
    CodeTab(
      label: 'Read me',
      content:
          'Plain text stays readable without a language.\n'
          'Copy a different tab to check the clipboard content.',
    ),
  ],
);
