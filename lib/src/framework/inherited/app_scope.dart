part of 'index.dart';

/// {@template AppScope}
/// An inherited component created by [NakiApp] that provides
/// layout and state information to descendant components.
/// {@endtemplate}
class AppScope extends InheritedComponent {
  /// {@macro AppScope}
  AppScope({this.isIsland = false, required super.child});

  /// Whether the [NakiApp] that created this scope is an island:
  /// a `@client` app hydrated on a page whose own [NakiApp] was
  /// rendered by the server.
  ///
  /// Its descendants keep the page's theme and styles,
  /// as in any other island. See [isNakiIsland].
  final bool isIsland;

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

/// (Internal) ID of the style element every island of a page shares.
const String nakiIslandStylesId = 'naki-island-styles';

/// (Internal) Whether [context] belongs to an island: a
/// `@client` component hydrated on its own, on a page whose
/// [NakiApp] was rendered by the server.
///
/// An island can't see the app's scopes, but the page already
/// has the app's theme and styles, so an island must add to
/// them and never replace them. A [NakiApp] hydrated in an
/// island passes this on through [AppScope.isIsland].
///
/// Always `false` in server-side, where islands
/// render inside [NakiApp].
bool isNakiIsland(BuildContext context) {
  if (!kIsWeb) return false;

  final scope = AppScope.of(context);
  if (scope != null) return scope.isIsland;

  return document.documentElement!.hasAttribute(nakiAppAttribute);
}
