import 'package:jaspr/dom.dart' hide Padding;
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import '../models/todo_item.dart';
import '../services/todo_storage.dart';

import 'empty_state.dart';
import 'todo_filter_bar.dart';
import 'todo_header.dart';
import 'todo_input.dart';
import 'todo_item_tile.dart';

class Content extends StatefulComponent {
  const Content({super.key});

  @override
  State<Content> createState() => _ContentState();
}

class _ContentState extends State<Content> {
  late final OverlayController _snackbarController;

  String _snackbarMessage = '';
  List<TodoItem> _todos = [];
  TodoFilter _filter = TodoFilter.all;

  List<ScrollPhysics> _scrollPhysics = [
    const ClampingScrollPhysics(),
    const BouncingScrollPhysics(),
  ];

  @override
  void setState(VoidCallback fn) {
    if (mounted && kIsWeb) super.setState(fn);
  }

  @override
  void initState() {
    super.initState();
    _todos = TodoStorage.load();
    _snackbarController = OverlayController();
  }

  @override
  void dispose() {
    _snackbarController.dispose();
    super.dispose();
  }

  void _save() => TodoStorage.save(_todos);

  void _showFeedback(String message) {
    setState(() => _snackbarMessage = message);
    _snackbarController.open();
  }

  void _addTodo(String title) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final item = TodoItem(
      id: now.toString(),
      title: title,
      isCompleted: false,
      createdAt: now,
    );

    _todos = [..._todos, item];

    _showFeedback('Task added');
    _save();
  }

  void _toggleTodo(String id, bool completed) {
    _todos = _todos
        .map((t) => t.id == id ? t.copyWith(isCompleted: completed) : t)
        .toList();
    _showFeedback(completed ? 'Task completed' : 'Task marked active');
    _save();
  }

  void _deleteTodo(String id) {
    _todos = _todos.where((t) => t.id != id).toList();
    _showFeedback('Task removed');
    _save();
  }

  void _toggleScrollPhysics(bool canScroll) {
    if (!canScroll) {
      _showFeedback('Tasks list is not scrollable');
      return;
    }

    setState(() => _scrollPhysics = _scrollPhysics.reversed.toList());
    _showFeedback(
      '${_scrollPhysics.first.type.name} scroll physics'.toSentenceCase(),
    );
  }

  @override
  Component build(BuildContext context) {
    return SingleChildScrollView(
      physics: _scrollPhysics.first,
      padding: const EdgeInsets.symmetric(
        horizontal: Dim.px(16),
        vertical: Dim.px(24),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: MediaQueryProvider(
          id: 'todo-container',
          builder: (context) {
            final totalCount = _todos.length;
            final completedCount = _todos.where((t) => t.isCompleted).length;
            final activeCount = totalCount - completedCount;

            final mqHeight = MediaQueryProvider.heightOf(context) ?? 0;
            final isScrollable = mqHeight > PlatformData.current.height;

            final filteredTodos = _todos.where((todo) {
              switch (_filter) {
                case TodoFilter.all:
                  return true;
                case TodoFilter.active:
                  return !todo.isCompleted;
                case TodoFilter.completed:
                  return todo.isCompleted;
              }
            }).toList();

            return Container(
              width: const Dim.percent(100),
              constraints: const SizeConstraints(maxWidth: Dim.px(540)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // header
                  TodoHeader(
                    totalCount: totalCount,
                    completedCount: completedCount,
                  ),

                  // input
                  TodoInput(onAdd: _addTodo),

                  // filter bar
                  if (_todos.isNotEmpty)
                    TodoFilterBar(
                      activeCount: activeCount,
                      currentFilter: _filter,
                      onFilterChanged: (f) => setState(() => _filter = f),
                      hasCompleted: completedCount > 0,
                      toggle: () => _toggleScrollPhysics(isScrollable),
                    ),

                  // items
                  if (filteredTodos.isEmpty)
                    EmptyState(filter: _filter)
                  else
                    Column(
                      spacing: 8,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: filteredTodos
                          .map(
                            (todo) => TodoItemTile(
                              key: ValueKey(todo.id),
                              todo: todo,
                              onToggle: (checked) =>
                                  _toggleTodo(todo.id, checked),
                              onDelete: () => _deleteTodo(todo.id),
                            ),
                          )
                          .toList(),
                    ),

                  // Footer
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: Dim.px(30)),
                      child: Wrap(
                        alignment: MainAxisAlignment.center,
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          const _JasprBadge(),
                          NakiText(
                            '&',
                            style: TextStyle(color: context.subtitleColor),
                          ),
                          const NakiBadge(),
                        ],
                      ),
                    ),
                  ),

                  // snackbar
                  Snackbar(
                    controller: _snackbarController,
                    duration: const Duration(seconds: 5),
                    position: SnackbarPosition.top,
                    content: NakiText(_snackbarMessage),
                    showCloseIcon: true,
                    backgroundColor: context.primaryColor,
                    foregroundColor: Colors.white,
                    closeIconColor: Colors.white.withOpacity(80),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// A "Built with Jaspr" badge that follows the active theme.
///
/// [JasprBadge] only has fixed shades, so both are rendered and CSS hides
/// the one that doesn't match: the root's mode class when the theme is set,
/// otherwise the OS preference. This picks the right shade before
/// hydration, where the server can't know the device's setting.
class _JasprBadge extends StatelessComponent {
  const _JasprBadge();

  static const _light = 'jaspr-badge-light';
  static const _dark = 'jaspr-badge-dark';
  static const _system = 'html:not(.naki-light-mode):not(.naki-dark-mode)';
  static const _hidden = {'display': 'none'};

  static final _rules = [
    css(
      'html.naki-dark-mode .$_light, '
      'html.naki-light-mode .$_dark',
    ).styles(raw: _hidden),

    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.dark), [
      css('$_system .$_light').styles(raw: _hidden),
    ]),

    css.media(const MediaQuery.all(prefersColorScheme: ColorScheme.light), [
      css('$_system .$_dark').styles(raw: _hidden),
    ]),
  ];

  @override
  Component build(BuildContext context) {
    return StyleScope(
      id: 'example.jaspr-badge',
      rules: _rules,
      child: const a(
        href: 'https://jaspr.site',
        target: Target.blank,
        attributes: {'rel': 'noopener', 'aria-label': 'Built with Jaspr'},
        styles: Styles(raw: {'display': 'inline-flex'}),
        [
          NakiWrapElement(classes: _light, child: JasprBadge.light()),
          NakiWrapElement(classes: _dark, child: JasprBadge.dark()),
        ],
      ),
    );
  }
}
