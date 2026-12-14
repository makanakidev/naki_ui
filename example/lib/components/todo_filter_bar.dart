import 'package:jaspr/dom.dart' hide Padding;
import 'package:jaspr/jaspr.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/theme.dart';

import '../models/todo_item.dart';

class TodoFilterBar extends StatelessComponent {
  final int activeCount;
  final TodoFilter currentFilter;
  final ValueChanged<TodoFilter> onFilterChanged;
  final bool hasCompleted;
  final VoidCallback? toggle;

  const TodoFilterBar({
    super.key,
    required this.activeCount,
    required this.currentFilter,
    required this.onFilterChanged,
    required this.hasCompleted,
    this.toggle,
  });

  @override
  Component build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      scrollable: true,
      children: [
        // item counter
        BreakPointWrapper(
          minWidth: 480,
          child: NakiText(
            '$activeCount ${activeCount <= 1 ? 'item' : 'items'} left',
            style: TextStyle(
              color: context.subtitleColor,
              fontSize: const Dim.rem(0.875),
              fontWeight: FontWeight.w500,
              lineHeight: Dim.normal,
            ),
          ),
        ),

        // filters buttons
        Row(
          spacing: 6,
          mainAxisSize: MainAxisSize.min,
          children: [
            // toggle scroll physics button
            Button.text(
              'Toggle scroll physics',
              gradient: Gradient.oceanBreeze,
              margin: const EdgeInsets.only(right: Dim.px(5)),
              foregroundColor: Colors.white,
              onTap: toggle,
            ),

            ...TodoFilter.values.map((filter) {
              if (filter == currentFilter) {
                return Button.text(
                  filter.label,
                  onTap: () => onFilterChanged(filter),
                );
              } else {
                return Opacity(
                  opacity: 0.5,
                  child: Button.text(
                    filter.label,
                    onTap: () => onFilterChanged(filter),
                  ),
                );
              }
            }),
          ],
        ),
      ],
    );
  }
}
