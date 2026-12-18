import 'package:jaspr/dom.dart' hide Padding;
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import 'content.dart';
import 'showcase/basics_page.dart';
import 'showcase/forms_page.dart';
import 'showcase/layout_page.dart';
import 'showcase/overlays_page.dart';

const _navItems = [
  BottomNavigationBarItem(
    icon: MaterialIcons.icon_round_task_alt,
    label: 'Tasks',
  ),
  BottomNavigationBarItem(
    icon: MaterialIcons.icon_round_widgets,
    label: 'Basics',
  ),
  BottomNavigationBarItem(
    icon: MaterialIcons.icon_round_edit_note,
    label: 'Forms',
  ),
  BottomNavigationBarItem(
    icon: MaterialIcons.icon_round_dashboard,
    label: 'Layout',
  ),
  BottomNavigationBarItem(
    icon: MaterialIcons.icon_round_layers,
    label: 'Overlays',
  ),
];

/// App scaffold whose bottom navigation bar drives a [PageView].
class AppShell extends StatefulComponent {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final _pageController = PageController();

  List<BottomNavigationBarType> get navbarTypes => [
    BottomNavigationBarType.frostedGlass,
    if (!PlatformData.current.isWebKit) BottomNavigationBarType.liquidGlass,
    BottomNavigationBarType.floating,
    BottomNavigationBarType.fixed,
  ];

  BottomNavigationBarType _currentNavbar = BottomNavigationBarType.frostedGlass;

  int _page = 0;

  /// Page a navigation bar tap is scrolling to, if any.
  int? _targetPage;

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    _targetPage = index;
    setState(() => _page = index);
    _pageController.animateToPage(index);
  }

  void _onPageChanged(int page) {
    if (_targetPage != null && page != _targetPage) return;
    _targetPage = null;
    if (page != _page) setState(() => _page = page);
  }

  void _showMessage(BuildContext ctx, String message) {
    showSnackbar(
      ctx,
      Snackbar(
        duration: const Duration(seconds: 5),
        position: SnackbarPosition.top,
        content: NakiText(message),
        showCloseIcon: true,
        backgroundColor: ctx.primaryColor,
        foregroundColor: Colors.white,
        closeIconColor: Colors.white.withOpacity(80),
      ),
    );
  }

  void _changeNavbar(BuildContext ctx) {
    final idx = navbarTypes.indexOf(_currentNavbar);
    setState(
      () => _currentNavbar = idx >= navbarTypes.length - 1
          ? navbarTypes.first
          : navbarTypes[idx + 1],
    );
    _showMessage(ctx, 'Navbar type: ${_currentNavbar.name}');
  }

  @override
  Component build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleText: 'Naki UI',
        actions: [
          BreakPointWrapper(
            minWidth: 780.02,
            child: Builder(
              builder: (ctx) => Button.text(
                'Change Navbar',
                backgroundColor: Colors.transparent,
                foregroundColor: context.textColor,
                hoverColor: context.textColor.withOpacity(0.1),
                padding: const EdgeInsets.all(Dim.px(10)),
                onTap: () => _changeNavbar(ctx),
                attributes: const {'aria-label': 'Change navbar type'},
              ),
            ),
          ),

          Button.icon(
            context.themeMode == ThemeMode.dark
                ? MaterialIcons.icon_twotone_dark_mode
                : context.themeMode == ThemeMode.light
                ? MaterialIcons.icon_twotone_light_mode
                : MaterialIcons.icon_twotone_auto_mode,
            padding: const EdgeInsets.all(Dim.px(6)),
            backgroundColor: Colors.transparent,
            foregroundColor: context.textColor,
            hoverColor: context.textColor.withOpacity(0.1),
            onTap: context.toggleTheme,
            semanticLabel: 'Toggle theme mode',
          ),
        ],
      ),
      extendBody: _currentNavbar.isElevated,
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        physics: const ClampingScrollPhysics(),
        children: [
          const Content(),
          const BasicsPage(),
          FormsPage(onMessage: _showMessage),
          const LayoutPage(),
          const OverlaysPage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: _currentNavbar,
        selectedIndex: _page,
        onTap: _onNavTap,
        enableFeedback: !PlatformData.current.isDesktop,
        items: _navItems,
      ),
      floatingActionButton: BreakPointWrapper(
        maxWidth: 780,
        child: Builder(
          builder: (ctx) => Card(
            child: const Icon(MaterialIcons.icon_round_shuffle, size: 28),
            elevation: 2,
            decoration: BoxDecoration(
              backgroundColor: context.primaryColor,
              foregroundColor: Colors.white,
              alignment: Alignment.center,
            ),
            height: const Dim.px(50),
            width: const Dim.px(50),
            borderRadius: BorderRadiusData.circular,
            onTap: () => _changeNavbar(ctx),
          ),
        ),
      ),
    );
  }
}
