@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';
import 'package:naki_ui/framework.dart';
import 'package:naki_ui/naki_ui.dart';
import 'package:naki_ui/src/styles/css.dart';
import 'package:naki_ui/src/styles/rules.dart';
import 'package:naki_ui/src/theme/tokens.dart';
import 'package:naki_ui/theme.dart';

void main() {
  group('component styles', () {
    test('props set only the given tokens', () {
      const style = ButtonStyle(
        backgroundColor: Colors.red,
        height: Dim.px(40),
      );

      expect(style.props, {
        Tokens.current.buttonBackgroundColor.name: Colors.red.value,
        Tokens.current.buttonHeight.name: '40px',
      });
      expect(const ButtonStyle().props, isEmpty);
    });

    test('a dialog style sets the glass and barrier blurs', () {
      expect(
        const DialogStyle(glassBlur: Dim.px(24), barrierBlur: Dim.px(2)).props,
        {
          Tokens.current.dialogGlassBlur.name: '24px',
          Tokens.current.barrierBlur.name: '2px',
        },
      );
      expect(
        Css.nakiDialogStyle['backdrop']?['backdrop-filter'],
        contains(Tokens.current.barrierBlur.name),
      );
    });

    test('copyWith keeps unset fields and compares by value', () {
      const style = DialogStyle(barrierColor: Colors.black);
      final copy = style.copyWith(backgroundColor: Colors.white);

      expect(copy.barrierColor, Colors.black);
      expect(copy.backgroundColor, Colors.white);
      expect(
        copy,
        const DialogStyle(
          barrierColor: Colors.black,
          backgroundColor: Colors.white,
        ),
      );
    });

    test('switch rules colour each state from its token', () {
      final rules = Rules.nakiSwitchRules.toCss();

      expect(
        rules,
        contains(Tokens.current.switchActiveColor.css),
      );
      expect(
        rules,
        contains(Tokens.current.switchInactiveColor.css),
      );
      expect(
        rules,
        contains(Tokens.current.switchThumbColor.css),
      );
      expect(
        const SwitchStyle(activeColor: Colors.green).props,
        {Tokens.current.switchActiveColor.name: Colors.green.value},
      );
    });

    testComponents('a component property wins over its style', (
      tester,
    ) async {
      tester.pumpComponent(
        const AppBar(
          backgroundColor: Colors.blue,
          style: AppBarStyle(
            backgroundColor: Colors.red,
            height: Dim.px(72),
          ),
        ),
      );
      await tester.pump();

      // the style's height applies, its background loses to the property
      expect(
        find.byComponentPredicate(
          (c) =>
              c is DomComponent &&
              c.styles?.properties[Tokens.current.appbarHeight.name] ==
                  '72px' &&
              c.styles?.properties[Tokens.current.appbarBgColor.name] ==
                  Colors.blue.value,
        ),
        findsOneComponent,
      );
    });

    testComponents('a grid takes physics and direction from its style', (
      tester,
    ) async {
      // clamping physics stops overscroll along the scroll axis
      bool isGrid(Component c, {required bool horizontal}) =>
          c is DomComponent &&
          c.styles?.properties['overflow-x'] ==
              (horizontal ? 'auto' : 'hidden') &&
          c.styles?.properties['overscroll-behavior-${horizontal ? 'x' : 'y'}'] ==
              'none';

      tester.pumpComponent(
        div([
          GridView.count(
            2,
            style: const GridViewStyle(
              direction: ScrollDirection.horizontal,
              physics: ClampingScrollPhysics(),
            ),
            children: const [NakiText('A')],
          ),
          GridView.count(
            2,
            direction: ScrollDirection.vertical,
            style: const GridViewStyle(
              direction: ScrollDirection.horizontal,
              physics: ClampingScrollPhysics(),
            ),
            children: const [NakiText('B')],
          ),
        ]),
      );
      await tester.pump();

      // the style's direction applies, and the grid's own direction wins
      expect(
        find.byComponentPredicate((c) => isGrid(c, horizontal: true)),
        findsOneComponent,
      );
      expect(
        find.byComponentPredicate((c) => isGrid(c, horizontal: false)),
        findsOneComponent,
      );
    });

    testComponents('a list takes physics and direction from its style', (
      tester,
    ) async {
      // clamping physics stops overscroll along the scroll axis
      bool isList(Component c, {required bool horizontal}) =>
          c is DomComponent &&
          c.styles?.properties['flex-direction'] ==
              (horizontal ? 'row' : 'column') &&
          c.styles?.properties['overscroll-behavior-${horizontal ? 'x' : 'y'}'] ==
              'none';

      const style = ListViewStyle(
        direction: ScrollDirection.horizontal,
        physics: ClampingScrollPhysics(),
      );

      tester.pumpComponent(
        div([
          const ListView(style: style, children: [NakiText('A')]),
          ListView.builder(
            direction: ScrollDirection.vertical,
            style: style,
            itemCount: 1,
            itemBuilder: (context, index) => const NakiText('B'),
          ),
        ]),
      );
      await tester.pump();

      // the style's direction applies, and the list's own direction wins
      expect(
        find.byComponentPredicate((c) => isList(c, horizontal: true)),
        findsOneComponent,
      );
      expect(
        find.byComponentPredicate((c) => isList(c, horizontal: false)),
        findsOneComponent,
      );
    });

    testComponents('unset sizes leave the theme tokens in charge', (
      tester,
    ) async {
      bool setsVar(Component c, String tag, Token token) =>
          c is DomComponent &&
          (c.tag == tag || c.classes?.contains(tag) == true) &&
          c.styles?.properties.containsKey(token.name) == true;

      tester.pumpComponent(
        div([
          const Spinner(),
          const Slider(id: 'volume'),
          Checkbox(onChange: (_) {}),
        ]),
      );
      await tester.pump();

      expect(
        find.byComponentPredicate(
          (c) => setsVar(c, 'naki-spinner', Tokens.current.spinnerSize),
        ),
        findsNothing,
      );
      expect(
        find.byComponentPredicate(
          (c) => setsVar(c, 'naki-spinner', Tokens.current.spinnerBorderWidth),
        ),
        findsNothing,
      );
      expect(
        find.byComponentPredicate(
          (c) => setsVar(c, 'naki-slider', Tokens.current.sliderThumbSize),
        ),
        findsNothing,
      );
      expect(
        find.byComponentPredicate(
          (c) => setsVar(c, 'naki-checkbox', Tokens.current.checkboxSize),
        ),
        findsNothing,
      );
    });

    testComponents('a button style hover color turns on hover', (
      tester,
    ) async {
      tester.pumpComponent(
        Button(
          style: const ButtonStyle(
            hoverColor: Colors.red,
            disabledBackgroundColor: Colors.blue,
          ),
          onTap: () {},
          child: const NakiText('Save'),
        ),
      );
      await tester.pump();

      expect(
        find.byComponentPredicate(
          (c) =>
              c is DomComponent &&
              c.attributes?.containsKey('hvr') == true &&
              c.styles?.properties[Tokens.buttonHoverVariable] ==
                  Colors.red.value &&
              c.styles?.properties[Tokens.current.disabledBgColor.name] ==
                  Colors.blue.value,
        ),
        findsOneComponent,
      );
    });

    testComponents('a spinner property wins over its style', (tester) async {
      tester.pumpComponent(
        const Spinner(
          size: Dim.px(40),
          style: SpinnerStyle(size: Dim.px(16), borderWidth: Dim.px(3)),
        ),
      );
      await tester.pump();

      expect(
        find.byComponentPredicate(
          (c) =>
              c is DomComponent &&
              c.styles?.properties[Tokens.current.spinnerSize.name] == '40px' &&
              c.styles?.properties[Tokens.current.spinnerBorderWidth.name] ==
                  '3px',
        ),
        findsOneComponent,
      );
    });

    testComponents('a list reads its extent from the theme or its style', (
      tester,
    ) async {
      String? listVar(Component c) => c is DomComponent
          ? c.styles?.properties[Tokens.listViewHeightVariable]
          : null;

      tester.pumpComponent(
        const div([
          ListView(
            style: ListViewStyle(itemExtentHeight: Dim.px(48)),
            children: [NakiText('A')],
          ),
          ListView(
            itemExtent: Dim.px(64),
            children: [NakiText('B')],
          ),
        ]),
      );
      await tester.pump();

      // without its own extent a list defers to the token, which the
      // style sets on the same element
      expect(
        find.byComponentPredicate(
          (c) =>
              listVar(c) == Tokens.current.listViewItemExtentHeight.css &&
              (c as DomComponent).styles?.properties[Tokens
                      .current
                      .listViewItemExtentHeight
                      .name] ==
                  '48px',
        ),
        findsOneComponent,
      );
      expect(
        find.byComponentPredicate((c) => listVar(c) == '64px'),
        findsOneComponent,
      );
    });

    testComponents('card and checkbox styles set their tokens', (
      tester,
    ) async {
      tester.pumpComponent(
        div([
          const Card(
            style: CardStyle(
              backgroundColor: Colors.red,
              hoverShadow: Shadow(offsetY: 4, blurRadius: 12),
            ),
            child: NakiText('Card'),
          ),
          Checkbox(
            color: Colors.green,
            style: const CheckboxStyle(color: Colors.red, size: Dim.px(18)),
            onChange: (_) {},
          ),
        ]),
      );
      await tester.pump();

      expect(
        find.byComponentPredicate(
          (c) =>
              c is DomComponent &&
              c.tag == 'naki-card' &&
              c.attributes?.containsKey('hvr') == true &&
              c.styles?.properties[Tokens.current.cardBgColor.name] ==
                  Colors.red.value,
        ),
        findsOneComponent,
      );
      expect(
        find.byComponentPredicate(
          (c) =>
              c is DomComponent &&
              c.styles?.properties[Tokens.current.checkboxColor.name] ==
                  Colors.green.value &&
              c.styles?.properties[Tokens.current.checkboxSize.name] == '18px',
        ),
        findsOneComponent,
      );
    });

    testComponents('a segmented style error color beats the decoration', (
      tester,
    ) async {
      tester.pumpComponent(
        const SegmentedInput(
          id: 'code',
          decoration: InputDecoration(
            errorStyle: TextStyle(color: Colors.blue),
          ),
          style: SegmentedInputStyle(errorBorderColor: Colors.red),
        ),
      );
      await tester.pump();

      expect(
        find.byComponentPredicate(
          (c) =>
              c is DomComponent &&
              c.tag == 'naki-segmentedfield' &&
              c.styles?.properties[Tokens.current.errorColor.name] ==
                  Colors.red.value,
        ),
        findsOneComponent,
      );
    });

    testComponents('carousel items take their extent from the token', (
      tester,
    ) async {
      bool isItem(Component c) =>
          c is DomComponent &&
          c.classes == 'naki-carousel-item' &&
          c.styles?.properties['width'] ==
              Tokens.current.carouselItemExtent.css;

      bool isRoot(Component c, String? extent) =>
          c is DomComponent &&
          c.tag == 'naki-carouselview' &&
          c.styles?.properties[Tokens.current.carouselItemExtent.name] ==
              extent;

      tester.pumpComponent(
        const div([
          CarouselView(
            style: CarouselViewStyle(itemExtent: Dim.px(200)),
            children: [NakiText('A')],
          ),
          CarouselView(
            itemExtent: Dim.px(120),
            style: CarouselViewStyle(itemExtent: Dim.px(200)),
            children: [NakiText('B')],
          ),
        ]),
      );
      await tester.pump();

      expect(find.byComponentPredicate(isItem), findsNComponents(2));
      expect(
        find.byComponentPredicate((c) => isRoot(c, '200px')),
        findsOneComponent,
      );
      expect(
        find.byComponentPredicate((c) => isRoot(c, '120px')),
        findsOneComponent,
      );
    });

    testComponents('a style header border color draws table header borders', (
      tester,
    ) async {
      tester.pumpComponent(
        Table(
          headers: const [NakiText('A'), NakiText('B')],
          rows: const [],
          style: const TableStyle(headerBorderColor: Colors.red),
        ),
      );
      await tester.pump();

      expect(
        find.byComponentPredicate(
          (c) =>
              c is DomComponent &&
              c.tag == 'th' &&
              c.styles?.properties['border-bottom'] != null,
        ),
        findsNComponents(2),
      );
    });
  });

  group('BoxDecoration.color', () {
    test('sets the background color', () {
      expect(
        const BoxDecoration(color: Colors.red).props['background-color'],
        Colors.red.value,
      );
    });

    test('equals the deprecated backgroundColor form', () {
      expect(
        const BoxDecoration(color: Colors.red),
        // ignore: deprecated_member_use_from_same_package
        const BoxDecoration(backgroundColor: Colors.red),
      );
    });
  });
}
