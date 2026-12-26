part of 'index.dart';

/// Allocates hydration-stable DOM ids within a root theme tree.
final class NakiDomIdRegistry {
  /// Shared by every `@client` component of the page, so that no two
  /// allocate the same id.
  static final client = NakiDomIdRegistry(namespace: 'client-');

  /// Sets this registry's ids apart from those of the page's
  /// other registries.
  final String namespace;

  // Expando keeps component contexts weakly referenced, so unmounted
  // trees do not accumulate in long-lived applications.
  final Expando<Map<String, String>> _ids = Expando('nakiDomIds');
  int _nextId = 0;

  /// Creates a registry whose ids start with [namespace].
  NakiDomIdRegistry({this.namespace = ''});

  String resolve(BuildContext owner, String prefix) {
    final ownerIds = _ids[owner] ??= <String, String>{};
    return ownerIds.putIfAbsent(
      prefix,
      () => '${prefix}_nakidom_$namespace${(_nextId++).toRadixString(36)}',
    );
  }
}
