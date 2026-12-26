part of 'index.dart';

/// {@template AppScope}
/// An inherited component created by [NakiApp] that provides
/// layout and state information to descendant components.
/// {@endtemplate}
class AppScope extends InheritedComponent {
  /// {@macro AppScope}
  AppScope({this.isClientComponent = false, required super.child});

  /// Whether the [NakiApp] that created this scope is a `@client`
  /// component: an app hydrated on a page whose own [NakiApp] was
  /// rendered by the server.
  ///
  /// Its descendants keep the page's theme and styles, as in any
  /// other `@client` component. See [isNakiClientComponent].
  final bool isClientComponent;

  /// Finds the nearest [AppScope] instance in the component tree.
  /// This scans the component tree upwards from the component [context]
  /// until it finds an instance of [AppScope].
  ///
  /// If no [AppScope] is found, it returns `null`.
  static AppScope? of(BuildContext context) =>
      context.dependOnInheritedComponentOfExactType<AppScope>();

  @override
  bool updateShouldNotify(AppScope oldComponent) => false;
}

/// (Internal) Attribute a server-rendered [NakiApp] sets on `<html>`.
const String nakiAppAttribute = 'data-naki-app';

/// (Internal) ID of the style element of a page's own [StyleHost].
const String nakiStylesId = 'naki-styles';

/// (Internal) ID of the style element every `@client` component of a
/// page shares. The first one to hydrate adds it right after the section
/// of the head that Jaspr manages.
const String nakiClientStylesId = 'naki-client-styles';

/// (Internal) Whether [context] belongs to a `@client` component
/// hydrated on its own, on a page whose [NakiApp] was rendered by
/// the server.
///
/// Such a component can't see the app's scopes, but the page
/// already has the app's theme and styles, so it must add to them
/// and never replace them. A [NakiApp] hydrated as a `@client`
/// component passes this on through [AppScope.isClientComponent].
///
/// Always `false` in server-side, where `@client` components
/// render inside [NakiApp].
bool isNakiClientComponent(BuildContext context) {
  if (!kIsWeb) return false;

  final scope = AppScope.of(context);
  if (scope != null) return scope.isClientComponent;

  return document.documentElement!.hasAttribute(nakiAppAttribute);
}
