import 'package:jaspr/dom.dart' hide Padding;
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import 'showcase.dart';

/// The input and selection groups.
class FormsPage extends StatefulComponent {
  const FormsPage({super.key, required this.onMessage});

  /// Reports a short status message.
  final void Function(BuildContext context, String message) onMessage;

  @override
  State<FormsPage> createState() => _FormsPageState();
}

class _FormsPageState extends State<FormsPage> {
  final _formKey = GlobalNodeKey<HTMLFormElement>();

  bool _newsletter = true;
  bool _notifications = false;
  String _shipping = 'standard';
  double _volume = 40;
  DateTime? _pickedDate;
  List<DateTime>? _pickedRange;
  DateTime? _pickedTime;

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  void _showMessage(String message) => component.onMessage(context, message);

  Component _pickerDemo({
    required String name,
    required String buttonLabel,
    required VoidCallback onTap,
    String? selectedText,
  }) {
    return Demo(
      name: name,
      child: Row(
        spacing: 12,
        children: [
          Button.text(buttonLabel, onTap: onTap),

          if (selectedText != null)
            NakiText(
              selectedText,
              style: TextStyle(color: context.subtitleColor),
            ),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _pickedDate ?? DateTime.now(),
    );

    if (picked != null) {
      setState(() => _pickedDate = picked);
      _showMessage('Date: ${picked.toDdMmmYyyy}');
    }
  }

  Future<void> _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: _pickedRange,
    );

    if (picked != null && picked.isNotEmpty) {
      setState(() => _pickedRange = picked);
      _showMessage('Range: ${picked.first.asRange(picked.last)}');
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _pickedTime ?? DateTime.now(),
    );

    if (picked != null) {
      setState(() => _pickedTime = picked);
      _showMessage('Time: ${picked.toTimeAmPm}');
    }
  }

  RadioButton _shippingOption(String value, String label) {
    return RadioButton(
      name: 'showcase-shipping',
      value: value,
      isSelected: _shipping == value,
      label: label,
      onChange: (selected) {
        if (selected) setState(() => _shipping = value);
      },
    );
  }

  @override
  Component build(BuildContext context) {
    return ShowcasePage(
      groups: [
        ShowcaseGroup(
          title: 'Inputs',
          subtitle: 'Text entry with validation built in.',
          demos: [
            Demo(
              name: 'TextField with focus',
              child: TextField(
                id: 'showcase-email',
                type: InputType.email,
                decoration: InputDecoration(
                  labelText: 'Email',
                  focusBorderColor: context.primaryColor,
                ),
              ),
            ),
            Demo(
              name: 'FormBuilder',
              child: FormBuilder(
                formKey: _formKey,
                spacing: 12,
                onSubmit: () => _showMessage('Form submitted'),
                children: [
                  TextField(
                    id: 'showcase-name',
                    type: InputType.text,
                    required: true,
                    validator: (value) {
                      final split = value.split(' ');
                      if (split.length != 2) {
                        return 'Please enter your first and last name';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      helperText: 'Enter your full name',
                    ),
                  ),
                  Button.text(
                    'Submit',
                    type: ButtonType.submit,
                    height: const Dim.px(40),
                    style: const ButtonStyle(width: Dim.px(150)),
                    border: BorderData.only(
                      radius: BorderRadiusData.all(
                        Dim.raw(context.themeTokens.roundSoft.css),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Demo(
              name: 'AutoCompleteField',
              child: AutoCompleteField(
                id: 'showcase-framework',
                options: const ['Jaspr', 'Flutter', 'Dart', 'Naki UI'],
                decoration: const InputDecoration(
                  labelText: 'Framework',
                  placeholderText: 'Type to search',
                  tooltip: 'Try typing "a" to see suggestions',
                ),
                onSelected: (selection) => _showMessage('Selected $selection'),
              ),
            ),
            Demo(
              name: 'SegmentedInput',
              child: SegmentedInput(
                id: 'showcase-pin',
                length: 4,
                type: SegmentedInputType.number,
                onCompleted: (pin) => _showMessage('PIN $pin'),
              ),
            ),
            Demo(
              name: 'Calendar',
              child: Calendar(
                id: 'showcase-trip',
                type: CalendarType.range,
                decoration: const InputDecoration(
                  labelText: 'Select trip dates',
                ),
                onSelectedRange: (range) =>
                    _showMessage('Trip: ${range.first.asRange(range.last)}'),
              ),
            ),
            Demo(
              name: 'Calendar with limits',
              child: Calendar(
                id: 'showcase-booking',
                type: CalendarType.date,
                minimum: DateTime.now(),
                maximum: DateTime.now().add(const Duration(days: 14)),
                decoration: const InputDecoration(
                  labelText: 'Book within two weeks',
                ),
                onSelected: (date) =>
                    _showMessage('Booked ${date.toDdMmmYyyy}'),
              ),
            ),
            Demo(
              name: 'Appointment booking',
              child: Calendar(
                id: 'appointment-booking',
                type: CalendarType.both,
                minimum: DateTime.now(),
                maximum: DateTime.now().add(const Duration(days: 30)),
                decoration: const InputDecoration(
                  labelText: 'Book appointment',
                ),
                onSelected: (date) =>
                    _showMessage('Appointment booked for ${date.toDateTime}'),
              ),
            ),
          ],
        ),
        ShowcaseGroup(
          title: 'Selection',
          subtitle: 'Controlled toggles, just pass the value and a callback.',
          demos: [
            Demo(
              name: 'Checkbox',
              child: Checkbox(
                isChecked: _newsletter,
                label: 'Subscribe to the newsletter',
                size: 22,
                shape: CheckboxShape.round,
                onChange: (value) => setState(() => _newsletter = value),
              ),
            ),
            Demo(
              name: 'RadioButton',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  _shippingOption('standard', 'Standard shipping'),
                  _shippingOption('express', 'Express shipping'),
                ],
              ),
            ),
            Demo(
              name: 'Switch',
              child: Switch(
                id: 'showcase-notifications',
                label: 'Notifications',
                isActive: _notifications,
                onChange: (value) => setState(() => _notifications = value),
              ),
            ),
            Demo(
              name: 'Switch — thumb icons',
              child: Switch(
                id: 'showcase-theme-toggle',
                label: 'Dark theme',
                isActive: context.brightness == Brightness.dark,
                activeIcon: MaterialSymbols.icon_dark_mode,
                inactiveIcon: MaterialSymbols.icon_light_mode,
                onChange: (dark) =>
                    context.setTheme(dark ? ThemeMode.dark : ThemeMode.light),
              ),
            ),
            Demo(
              name: 'Slider',
              child: Slider(
                id: 'showcase-volume',
                semanticLabel: 'Volume',
                value: _volume,
                showValueIndicator: true,
                width: const Dim.raw('min(300px, 100%)'),
                onChange: (value) => setState(() => _volume = value),
              ),
            ),
            Demo(
              name: 'Dropdown',
              child: Dropdown<String>(
                id: 'showcase-priority',
                placeholder: 'Choose priority',
                options: const [
                  DropdownItem(value: 'low', label: 'Low'),
                  DropdownItem(value: 'medium', label: 'Medium'),
                  DropdownItem(value: 'high', label: 'High'),
                  DropdownItem(label: 'Premium Plans', section: true),
                  DropdownItem(value: 'platinum', label: 'Platinum'),
                  DropdownItem(value: 'enterprise', label: 'Enterprise'),
                ],
                onSelected: (item) => _showMessage('Priority: ${item.label}'),
              ),
            ),
          ],
        ),
        ShowcaseGroup(
          title: 'Pickers',
          subtitle:
              'Imperative show* dialogs for picking dates, ranges, and times.',
          demos: [
            _pickerDemo(
              name: 'showDatePicker',
              buttonLabel: 'Pick date',
              onTap: _pickDate,
              selectedText: _pickedDate?.toDdMmmYyyy,
            ),
            _pickerDemo(
              name: 'showDateRangePicker',
              buttonLabel: 'Pick date range',
              onTap: _pickDateRange,
              selectedText: switch (_pickedRange) {
                final range? when range.isNotEmpty => range.first.asRange(
                  range.last,
                ),
                _ => null,
              },
            ),
            _pickerDemo(
              name: 'showTimePicker',
              buttonLabel: 'Pick time',
              onTap: _pickTime,
              selectedText: _pickedTime?.toTimeAmPm,
            ),
          ],
        ),
      ],
    );
  }
}
