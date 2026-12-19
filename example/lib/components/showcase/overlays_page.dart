import 'package:jaspr/dom.dart' hide Padding;
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import 'navigator_page.dart';
import 'showcase.dart';

enum _OverlaysTab {
  overlays('Overlays'),
  navigator('Navigator');

  const _OverlaysTab(this.label);

  final String label;
}

/// Dialog, BottomSheet, Drawer, Snackbar, Popover and Tooltip.
class OverlaysPage extends StatefulComponent {
  const OverlaysPage({super.key});

  @override
  State<OverlaysPage> createState() => _OverlaysPageState();
}

class _OverlaysPageState extends State<OverlaysPage> {
  final _dialog = OverlayController();
  final _glassDialog = OverlayController();
  final _sheet = OverlayController();
  final _drawer = OverlayController();
  final _snackbar = OverlayController();

  String? _popoverVisible;
  _OverlaysTab _activeTab = _OverlaysTab.overlays;

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  @override
  void dispose() {
    _dialog.dispose();
    _glassDialog.dispose();
    _sheet.dispose();
    _drawer.dispose();
    _snackbar.dispose();
    super.dispose();
  }

  Component _dialogFor(OverlayController controller, {bool glass = false}) {
    return Dialog(
      controller: controller,
      glass: glass,
      barrierDismissible: true,
      title: glass ? 'Glass dialog' : 'Dialog',
      subtitle: 'Tap outside to dismiss.',
      actions: [
        Button.text(
          'Close',
          onTap: controller.close,
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
      ],
    );
  }

  Future<void> _askToDelete() async {
    final deleted = await showDialog<bool>(
      context: context,
      title: 'Delete item?',
      subtitle: 'showDialog completes with the button you pick.',
      barrierDismissible: true,
      actions: (context) => [
        Button.text('Cancel', onTap: () => Navigator.pop(context, false)),
        Button.text(
          'Delete',
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          onTap: () => Navigator.pop(context, true),
        ),
      ],
    );

    if (!mounted) return;

    showSnackbar(
      context,
      Snackbar(
        position: SnackbarPosition.top,
        duration: const Duration(seconds: 2),
        content: NakiText(switch (deleted) {
          true => 'Deleted',
          false => 'Kept',
          null => 'Dismissed',
        }),
      ),
    );
  }

  Future<void> _pickShareTarget() async {
    Component option(BuildContext context, String label) => Button.text(
      label,
      onTap: () => Navigator.pop(context, label),
      width: const Dim.px(200),
      height: const Dim.px(40),
      padding: EdgeInsets.zero,
    );

    final target = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(Dim.px(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
          children: [
            const Heading('Share to', level: 3),
            option(context, 'Messages'),
            option(context, 'Mail'),
          ],
        ),
      ),
    );

    if (!mounted) return;

    showSnackbar(
      context,
      Snackbar(
        position: SnackbarPosition.top,
        duration: const Duration(seconds: 2),
        content: NakiText(target == null ? 'Dismissed' : 'Shared to $target'),
      ),
    );
  }

  Component _tabBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.surfaceVariantColor,
        borderRadius: BorderRadiusData.all(const Dim.px(10)),
        padding: const EdgeInsets.all(Dim.px(4)),
      ),
      child: Row(
        spacing: 4,
        children: [
          for (final tab in _OverlaysTab.values)
            Expanded(
              child: tab == _activeTab
                  ? Button.filled(
                      context.primaryColor,
                      key: ValueKey('overlays-tab-${tab.name}'),
                      width: const Dim.percent(100),
                      height: const Dim.px(36),
                      padding: EdgeInsets.zero,
                      border: BorderData.only(
                        radius: BorderRadiusData.all(const Dim.px(6)),
                      ),
                      foregroundColor: Colors.white,
                      attributes: const {
                        'role': 'tab',
                        'aria-selected': 'true',
                      },
                      onTap: () => setState(() => _activeTab = tab),
                      child: NakiText(tab.label),
                    )
                  : Button.text(
                      tab.label,
                      key: ValueKey('overlays-tab-${tab.name}'),
                      width: const Dim.percent(100),
                      height: const Dim.px(36),
                      padding: EdgeInsets.zero,
                      border: BorderData.only(
                        radius: BorderRadiusData.all(const Dim.px(6)),
                      ),
                      backgroundColor: Colors.transparent,
                      foregroundColor: context.subtitleColor,
                      attributes: const {
                        'role': 'tab',
                        'aria-selected': 'false',
                      },
                      onTap: () => setState(() => _activeTab = tab),
                    ),
            ),
        ],
      ),
    );
  }

  Component _overlaysGroup(BuildContext context) {
    return ShowcaseGroup(
      title: 'Overlays',
      subtitle: 'Controller driven, with focus and Escape handled for you.',
      demos: [
        Demo(
          name: 'Dialog',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Button.text('Open', onTap: _dialog.open),
              Button.text('Open glass', onTap: _glassDialog.open),
              Button.text('Show modal', onTap: _askToDelete),
              _dialogFor(_dialog),
              _dialogFor(_glassDialog, glass: true),
            ],
          ),
        ),
        Demo(
          name: 'BottomSheet',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Button.text('Open', onTap: _sheet.open),
              Button.text('Show modal', onTap: _pickShareTarget),
              BottomSheet(
                controller: _sheet,
                child: Padding(
                  padding: const EdgeInsets.all(Dim.px(24)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 20,
                    children: [
                      const Heading('Share', level: 3),
                      Button.text(
                        'Copy link',
                        onTap: _sheet.close,
                        width: const Dim.px(200),
                        height: const Dim.px(40),
                      ),
                      Button.text(
                        'Send by email',
                        onTap: _sheet.close,
                        width: const Dim.px(200),
                        height: const Dim.px(40),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Demo(
          name: 'Drawer',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Button.text('Open', onTap: _drawer.open),
              Drawer(
                controller: _drawer,
                position: DrawerPosition.left,
                width: const Dim.px(280),
                child: Padding(
                  padding: const EdgeInsets.all(Dim.px(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      const Heading('Menu', level: 3),
                      Button.text(
                        'Close',
                        height: const Dim.px(40),
                        onTap: _drawer.close,
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        width: const Dim.percent(100),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Demo(
          name: 'Snackbar',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Button.text('Show', onTap: _snackbar.open),
              Snackbar(
                controller: _snackbar,
                position: SnackbarPosition.top,
                duration: const Duration(seconds: 3),
                backgroundColor: Colors.green,
                content: const NakiText('Changes saved'),
                foregroundColor: Colors.white,
                closeIconColor: Colors.white.withOpacity(80),
                showCloseIcon: true,
              ),
            ],
          ),
        ),
        Demo(
          name: 'Popover',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: MainAxisAlignment.spaceBetween,
            children: [
              Popover(
                position: PopoverPosition.left,
                visible: _popoverVisible == 'left',
                content: const NakiText(
                  'Opens left, flips when there is no room',
                ),
                onClose: () => setState(() => _popoverVisible = null),
                child: Button.text(
                  'Left',
                  onTap: () => setState(() => _popoverVisible = 'left'),
                ),
              ),
              Popover(
                position: PopoverPosition.top,
                content: const NakiText('Shown on hover or focus'),
                child: Button.text('Hover'),
              ),
              Popover(
                position: PopoverPosition.bottom,
                visible: _popoverVisible == 'bottom',
                content: const NakiText(
                  'Anchored to its trigger, inside the safe area',
                ),
                onClose: () => setState(() => _popoverVisible = null),
                child: Button.text(
                  'Right',
                  onTap: () => setState(() => _popoverVisible = 'bottom'),
                ),
              ),
            ],
          ),
        ),
        Demo(
          name: 'Tooltip',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: MainAxisAlignment.spaceBetween,
            children: [
              Tooltip(
                text: 'Flips to stay on screen',
                position: TooltipPosition.left,
                child: Button.text('Left'),
              ),
              Tooltip(
                text: 'Shown on hover or focus',
                position: TooltipPosition.top,
                child: Button.text('Top'),
              ),
              Tooltip(
                text: 'Slides to stay on screen',
                position: TooltipPosition.right,
                child: Button.text('Right'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Component build(BuildContext context) {
    return ShowcasePage(
      header: _tabBar(context),
      groups: [
        if (_activeTab == _OverlaysTab.overlays)
          _overlaysGroup(context)
        else
          const NavigatorTab(),
      ],
    );
  }
}
