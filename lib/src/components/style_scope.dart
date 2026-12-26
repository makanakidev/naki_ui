import 'package:jaspr/dom.dart' show StyleRule;
import 'package:jaspr/jaspr.dart';

import '../framework/inherited/index.dart' show isNakiClientComponent;
import '../models/styles/index.dart'
    show StyleHost, StyleRegion, StyleRegistration, StyleRegistry;
import '../styles/rules.dart' show StyleRules;
import 'app/index.dart' show NakiApp;
import 'layout/index.dart' show NakiFragment;
import 'scaffold/index.dart' show Scaffold;

/// {@template StyleScope}
/// A component that registers CSS style rules while its [child]
/// is mounted, without a DOM wrapper.
///
/// Multiple scopes with the same [id] share rules until
/// the last instance is unmounted.
///
/// Inside a [NakiApp] or [Scaffold] host, rules are emitted only once
/// per [StyleRegion] with the highest [priority] across all scopes.
///
/// In a `@client` component with no host of its own, on a page whose
/// [NakiApp] the server rendered, the rules join the stylesheet every
/// `@client` component shares, which leaves out rules the server wrote.
/// {@endtemplate}
class StyleScope extends StatefulComponent {
  /// Stable stylesheet key, normally the component's name.
  final String id;

  /// Styles to register, excluding instance-specific inline properties.
  final List<StyleRule> rules;

  /// Cascade priority; higher values appear later.
  final int priority;

  /// Component rendered in its original DOM position.
  final Component child;

  /// {@macro StyleScope}
  const StyleScope({
    required this.id,
    required this.rules,
    required this.child,
    this.priority = 0,
    super.key,
  });

  @override
  State<StyleScope> createState() => _StyleScopeState();
}

class _StyleScopeState extends State<StyleScope> {
  StyleRegistry? _registry;
  StyleRegistration? _registration;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final registry = StyleRegistry.maybeOf(context);
    if (identical(registry, _registry)) return;

    _registration?.release();
    _registry = registry;

    _registration = registry?.register(
      component.id,
      component.rules,
      priority: component.priority,
    );
  }

  @override
  void didUpdateComponent(covariant StyleScope oldComponent) {
    super.didUpdateComponent(oldComponent);

    if (oldComponent.id != component.id) {
      _registration?.release();

      _registration = _registry?.register(
        component.id,
        component.rules,
        priority: component.priority,
      );
    } else {
      _registration?.update(component.rules, priority: component.priority);
    }
  }

  @override
  void dispose() {
    _registration?.release();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    if (_registry != null || component.rules.isEmpty) return component.child;

    // a host for the shared `@client` stylesheet, which this scope joins
    if (isNakiClientComponent(context)) {
      return StyleHost(
        child: StyleScope(
          id: component.id,
          rules: component.rules,
          priority: component.priority,
          child: component.child,
        ),
      );
    }

    return NakiFragment([
      Document.head(
        children: [StyleRules(component.rules, id: '${component.id}-style')],
      ),

      component.child,
    ]);
  }
}
