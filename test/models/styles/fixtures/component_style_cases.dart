import 'package:jaspr/dom.dart' show Colors, InputType, div;
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/components/overlays/index.dart'
    show NakiDatePickerDialog, NakiTimePickerDialog;
import 'package:naki_ui/src/models/overlays/index.dart' show OverlayHost;
import 'package:naki_ui/theme.dart';

/// A real consumer and the stylesheet selector it must register while mounted.
class ComponentStyleCase {
  final String name;
  final String selector;
  final Component Function() build;

  const ComponentStyleCase(this.name, this.selector, this.build);
}

/// Shared server/browser cases, using raw children so styled descendants cannot
/// accidentally supply the rules owned by the component under test.
final componentStyleCases = <ComponentStyleCase>[
  ComponentStyleCase(
    'Navigator',
    '.hide',
    () => const Navigator(home: div([])),
  ),
  ComponentStyleCase(
    'OverlayHost',
    'naki-overlayhost',
    () => const OverlayHost(child: div([])),
  ),
  ComponentStyleCase(
    'CodeBlock',
    '.naki-codeblock',
    () => CodeBlock(
      tabs: const [CodeTab(content: 'void main() {}', label: 'main.dart')],
    ),
  ),
  ComponentStyleCase(
    'Date picker dialog',
    '.naki-calendar',
    () => NakiDatePickerDialog(
      firstDate: DateTime(2025),
      lastDate: DateTime(2027),
      initialDate: DateTime(2026, 6, 10),
      isRange: false,
      title: 'Pick a date',
      barrierDismissible: true,
      semanticLabel: 'Date picker',
    ),
  ),
  ComponentStyleCase(
    'Time picker dialog',
    '.naki-calendar',
    () => NakiTimePickerDialog(
      initialTime: DateTime(2026, 6, 10, 12),
      title: 'Pick a time',
      barrierDismissible: true,
      semanticLabel: 'Time picker',
    ),
  ),
  ComponentStyleCase('NakiText', '.naki-text', () => const NakiText('Text')),
  ComponentStyleCase('Bold', '.naki-text', () => const Bold('Text')),
  ComponentStyleCase('Italic', '.naki-text', () => const Italic('Text')),
  ComponentStyleCase('Underline', '.naki-text', () => const Underline('Text')),
  ComponentStyleCase(
    'Strikethrough',
    '.naki-text',
    () => const Strikethrough('Text'),
  ),
  ComponentStyleCase('Heading', '.naki-text', () => const Heading('Text')),
  ComponentStyleCase(
    'SubHeading',
    '.naki-text',
    () => const SubHeading('Text'),
  ),
  ComponentStyleCase(
    'TextSpan',
    '.naki-text',
    () => const TextSpan(text: 'Text'),
  ),
  ComponentStyleCase(
    'ComponentSpan',
    '.naki-text',
    () => const ComponentSpan(child: div([])),
  ),
  ComponentStyleCase(
    'RichText',
    '.naki-text',
    () => const RichText(text: TextSpan(text: 'Text')),
  ),
  ComponentStyleCase(
    'Image',
    '.naki-image',
    () => const Image(
      'data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg"/>',
      darkSrc: 'data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg"/>',
    ),
  ),
  ComponentStyleCase(
    'GestureDetector',
    '.naki-gesture',
    () => const GestureDetector(gestures: Events(), child: div([])),
  ),
  ComponentStyleCase('NakiBadge', '.naki-badge', () => const NakiBadge()),
  ComponentStyleCase(
    'Banner',
    '.naki-banner',
    () => const Banner(primary: div([])),
  ),
  ComponentStyleCase(
    'Container',
    'naki-container',
    () => const Container(child: div([])),
  ),
  ComponentStyleCase('Card', '.naki-card', () => const Card(child: div([]))),
  ComponentStyleCase('Align', 'naki-align', () => const Align(child: div([]))),
  ComponentStyleCase(
    'AspectRatio',
    'naki-aspectratio',
    () => const AspectRatio(child: div([])),
  ),
  ComponentStyleCase(
    'SizedBox',
    'naki-sizedbox',
    () => const SizedBox.width(Dim.px(10)),
  ),
  ComponentStyleCase(
    'Stack',
    'naki-stack',
    () => const Stack(children: [div([])]),
  ),
  ComponentStyleCase(
    'Positioned',
    'naki-positioned',
    () => const Stack(
      children: [Positioned(left: Dim.px(0), child: div([]))],
    ),
  ),
  ComponentStyleCase(
    'Flexible',
    'naki-flexible',
    () => const Row(children: [Flexible(child: div([]))]),
  ),
  ComponentStyleCase(
    'Expanded',
    'naki-expanded',
    () => const Row(children: [Expanded(child: div([]))]),
  ),
  ComponentStyleCase(
    'Wrap',
    'naki-wrap',
    () => const Wrap(children: [div([])]),
  ),
  ComponentStyleCase(
    'ExpansionPanelList',
    '.naki-expansion',
    () => const ExpansionPanelList(),
  ),
  ComponentStyleCase(
    'ExpansionTile',
    '.naki-expansion',
    () => const ExpansionTile(title: div([])),
  ),
  ComponentStyleCase(
    'Visibility',
    '.hide',
    () => const Visibility(visible: false, maintainState: true, child: div([])),
  ),
  ComponentStyleCase(
    'Opacity',
    '.naki-opacity',
    () => const Opacity(opacity: 0.5, child: div([])),
  ),
  ComponentStyleCase(
    'Transform',
    '.naki-transform',
    () => const Transform(transform: 'scale(0.5)', child: div([])),
  ),
  ComponentStyleCase(
    'ColoredBox',
    '.naki-coloredbox',
    () => const ColoredBox(color: Colors.red, child: div([])),
  ),
  ComponentStyleCase(
    'RotatedBox',
    '.naki-rotatedbox',
    () => const RotatedBox(quarterTurns: 1, child: div([])),
  ),
  ComponentStyleCase(
    'ClipRect',
    '.naki-cliprect',
    () => const ClipRect(child: div([])),
  ),
  ComponentStyleCase(
    'ClipOval',
    '.naki-clipoval',
    () => const ClipOval(child: div([])),
  ),
  ComponentStyleCase(
    'BackdropFilter',
    '.naki-backdrop',
    () => BackdropFilter(filter: Filter()..applyBlur(2), child: const div([])),
  ),
  ComponentStyleCase('Label', '.naki-label', () => const Label('Label')),
  ComponentStyleCase(
    'FormBuilder',
    '.naki-form',
    () => FormBuilder(formKey: GlobalNodeKey(), children: const [div([])]),
  ),
  ComponentStyleCase(
    'TextField',
    '.naki-input',
    () => TextField(id: 'style-input', type: InputType.text),
  ),
  ComponentStyleCase(
    'SegmentedInput',
    '.naki-segmented',
    () => const SegmentedInput(id: 'style-segmented'),
  ),
  ComponentStyleCase(
    'AutoCompleteField',
    'naki-autocomplete',
    () => AutoCompleteField(options: const ['One'], onSelected: (_) {}),
  ),
  ComponentStyleCase(
    'Calendar',
    '.naki-calendar',
    () => Calendar(id: 'style-calendar', type: CalendarType.date),
  ),
  ComponentStyleCase(
    'Checkbox',
    'naki-checkbox',
    () => Checkbox(onChange: (_) {}),
  ),
  ComponentStyleCase(
    'RadioButton',
    'naki-radio',
    () => RadioButton(onChange: (_) {}),
  ),
  ComponentStyleCase('Switch', 'naki-switch', () => Switch(onChange: (_) {})),
  ComponentStyleCase(
    'Slider',
    '.naki-slider',
    () => const Slider(id: 'style-slider'),
  ),
  ComponentStyleCase(
    'Dropdown',
    'naki-dropdown',
    () => Dropdown<String>(
      options: const [DropdownItem(label: 'One', value: 'one')],
      onSelected: (_) {},
    ),
  ),
  ComponentStyleCase(
    'SingleChildScrollView',
    '.naki-singlechild-scrollview',
    () => const SingleChildScrollView(child: div([])),
  ),
  ComponentStyleCase(
    'ListView',
    '.naki-listview',
    () => const ListView(children: [div([])]),
  ),
  ComponentStyleCase(
    'ListView.builder',
    '.naki-listview',
    () => ListView.builder(itemCount: 1, itemBuilder: (_, _) => const div([])),
  ),
  ComponentStyleCase(
    'ListView.separated',
    '.naki-listview',
    () => ListView.separated(
      itemCount: 1,
      itemBuilder: (_, _) => const div([]),
      separatorBuilder: (_, _) => const div([]),
    ),
  ),
  ComponentStyleCase(
    'GridView',
    '.naki-gridview',
    () => const GridView(children: [div([])]),
  ),
  ComponentStyleCase(
    'GridView.builder',
    '.naki-gridview',
    () => GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemCount: 1,
      itemBuilder: (_, _) => const div([]),
    ),
  ),
  ComponentStyleCase(
    'PageView',
    '.naki-pageview',
    () => const PageView(children: [div([])]),
  ),
  ComponentStyleCase(
    'PageView.builder',
    '.naki-pageview',
    () => PageView.builder(itemCount: 1, itemBuilder: (_, _) => const div([])),
  ),
  ComponentStyleCase(
    'CarouselView',
    '.naki-carousel',
    () => const CarouselView(children: [div([])]),
  ),
  ComponentStyleCase(
    'StaggeredView',
    '.naki-staggered',
    () => const StaggeredView(children: [div([])]),
  ),
  ComponentStyleCase(
    'Table',
    '.naki-table',
    () => Table(headers: const [div([])]),
  ),
  ComponentStyleCase(
    'Tooltip',
    '.naki-tooltip',
    () => const Tooltip(text: 'Tip', child: div([])),
  ),
  ComponentStyleCase(
    'Popover',
    '.naki-popover',
    () => const Popover(child: div([]), content: div([])),
  ),
  ComponentStyleCase(
    'Sidebar',
    '.naki-sidebar',
    () => const Sidebar(child: div([])),
  ),
  ComponentStyleCase(
    'Drawer',
    '.naki-drawer',
    () => Drawer(
      controller: OverlayController(isOpen: true),
      child: const div([]),
    ),
  ),
  ComponentStyleCase(
    'Dialog',
    '.naki-dialog',
    () => Dialog(
      controller: OverlayController(isOpen: true),
      content: const div([]),
    ),
  ),
  ComponentStyleCase(
    'BottomSheet',
    '.naki-bottomsheet',
    () => BottomSheet(
      controller: OverlayController(isOpen: true),
      child: const div([]),
    ),
  ),
  ComponentStyleCase(
    'Snackbar',
    '.naki-snackbar',
    () => Snackbar(
      controller: OverlayController(isOpen: true),
      duration: const Duration(minutes: 1),
      content: const div([]),
    ),
  ),
];
