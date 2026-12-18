import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

class TodoInput extends StatefulComponent {
  final ValueChanged<String> onAdd;

  const TodoInput({super.key, required this.onAdd});

  @override
  State<TodoInput> createState() => _TodoInputState();
}

class _TodoInputState extends State<TodoInput> {
  String _currentText = '';

  void _submit() {
    final trimmed = _currentText.trim();
    if (trimmed.isNotEmpty) {
      component.onAdd(trimmed);
      setState(() => _currentText = '');
    }
  }

  @override
  Component build(BuildContext context) {
    return TextField(
      id: 'todo-text-input',
      type: InputType.text,
      expand: true,
      decoration: InputDecoration(
        border: BorderData(
          color: context.borderColor.withOpacity(0.3),
          width: const Dim.px(2),
        ),
        placeholderText: 'What needs to be done?',
        focusBorderColor: context.primaryColor,
      ),
      initialValue: _currentText,
      onTyping: (value) => _currentText = value,
      onSubmit: (_) => _submit(),
      trailingIcon: Button.icon(
        MaterialIcons.icon_round_add,
        attributes: const {'aria-label': 'Add new task'},
        onTap: _submit,
        height: const Dim.px(45),
        width: const Dim.px(45),
        border: BorderData.none,
        backgroundColor: context.primaryColor,
        foregroundColor: Colors.white,
        hoverColor: context.primaryColor.withLightness(0.5),
      ),
    );
  }
}
