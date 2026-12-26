part of 'index.dart';

/// Styles for a particular render scope (one component or subtree).
class StyleRegistry {
  final _entries = <String, _StyleEntry>{};
  final _listeners = <VoidCallback>{};

  bool _scheduled = false;
  bool _disposed = false;

  /// Whether [css] ends with the list of its keys,
  /// for `@client` components to read. Set by a
  /// server-side app's [StyleHost].
  bool _listsKeys = false;

  /// Keys the server already wrote, each with the
  /// hash of its rules. [css] leaves out an entry
  /// whose rules still match.
  Map<String, String> _written = const {};

  StyleRegistry();

  /// Finds the nearest registry without subscribing to stylesheet changes.
  static StyleRegistry? maybeOf(BuildContext context) => context
      .dependOnInheritedComponentOfExactType<_StyleRegistryScope>()
      ?.registry;

  /// Number of distinct component stylesheets currently registered.
  int get length => _entries.length;

  /// Whether this registry no longer accepts registrations or listeners.
  bool get isDisposed => _disposed;

  /// Compact CSS, with identical rules emitted only once.
  String get css {
    final rules = <String>{};

    final entries = _entries.entries.toList()
      ..sort((a, b) {
        final priority = a.value.priority.compareTo(b.value.priority);
        return priority != 0 ? priority : a.key.compareTo(b.key);
      });

    for (final MapEntry(:key, :value) in entries) {
      if (_written[key] case final written?
          when written == _hash(value.rules)) {
        continue;
      }
      rules.addAll(value.rules);
    }

    if (!_listsKeys || entries.isEmpty) return rules.join();

    final keys = [
      for (final MapEntry(:key, :value) in entries)
        '${Uri.encodeComponent(key)}:${_hash(value.rules)}',
    ];

    return '${rules.join()}/*$_keysMarker ${keys.join(' ')}*/';
  }

  /// Opens the list of keys at the end of a server-written stylesheet.
  static const _keysMarker = 'naki-keys';

  /// Skips the entries that [serverCss], a stylesheet whose registry
  /// listed its keys, already holds with the same rules.
  void _skipWritten(String serverCss) {
    final start = serverCss.lastIndexOf('/*$_keysMarker ');
    if (start < 0) return;

    final end = serverCss.indexOf('*/', start);
    if (end < 0) return;

    final list = serverCss.substring(start + _keysMarker.length + 3, end);

    _written = {
      for (final pair in list.split(' '))
        if (pair.lastIndexOf(':') case final colon when colon > 0)
          Uri.decodeComponent(pair.substring(0, colon)): pair.substring(
            colon + 1,
          ),
    };
  }

  /// A 32-bit FNV-1a hash of [rules], in hex. Built from 32-bit steps,
  /// so the server and the browser compute the same value.
  static String _hash(List<String> rules) {
    var hash = 0x811c9dc5;

    for (final rule in rules) {
      for (final unit in '$rule\n'.codeUnits) {
        hash = (hash ^ unit) & 0xffffffff;
        // hash * 16777619, as (hash << 24) + hash * 403, within 32 bits
        hash = (((hash << 24) & 0xffffffff) + hash * 403) & 0xffffffff;
      }
    }

    return hash.toRadixString(16);
  }

  StyleRegistration? register(
    String key,
    List<StyleRule> rules, {
    int priority = 0,
  }) {
    if (!_checkActive()) return null;

    assert(key.isNotEmpty, 'Style registration key must not be empty.');
    if (key.isEmpty) return null;

    final serialized = _serialize(rules);
    final entry = _entries[key];

    if (entry == null) {
      _entries[key] = _StyleEntry(serialized, priority);
      _notify();
    } else {
      if (!_checkCompatible(key, entry, serialized, priority)) return null;
      entry.owners++;
    }

    return StyleRegistration._(this, key, priority);
  }

  void addListener(VoidCallback listener) {
    if (!_checkActive()) return;
    _listeners.add(listener);
  }

  void removeListener(VoidCallback listener) => _listeners.remove(listener);

  void dispose() {
    _disposed = true;
    _entries.clear();
    _listeners.clear();
  }

  List<String> _serialize(List<StyleRule> rules) =>
      List.unmodifiable(rules.map(compactStyleRule));

  bool _checkActive() {
    assert(!_disposed, 'StyleRegistry has been disposed.');
    return !_disposed;
  }

  bool _checkCompatible(
    String key,
    _StyleEntry entry,
    List<String> rules,
    int priority,
  ) {
    final compatible =
        entry.priority == priority &&
        entry.rules.join('\n') == rules.join('\n');

    assert(compatible, 'Conflicting style registrations for "$key".');
    return compatible;
  }

  bool _update(
    StyleRegistration registration,
    List<StyleRule> rules,
    int priority,
  ) {
    if (!_checkActive()) return false;

    final entry = _entries[registration.key]!;
    final serialized = _serialize(rules);

    if (entry.owners > 1) {
      return _checkCompatible(registration.key, entry, serialized, priority);
    }

    if (entry.priority == priority &&
        entry.rules.join('\n') == serialized.join('\n')) {
      return true;
    }

    entry.rules = serialized;
    entry.priority = priority;
    _notify();

    return true;
  }

  void _release(String key) {
    if (_disposed) return;

    final entry = _entries[key];
    if (entry == null) return;
    entry.owners--;

    if (entry.owners == 0) {
      _entries.remove(key);
      _notify();
    }
  }

  void _notify() {
    if (_scheduled || _disposed) return;
    _scheduled = true;

    scheduleMicrotask(() {
      _scheduled = false;
      if (_disposed) return;

      for (final listener in _listeners.toList()) {
        if (_listeners.contains(listener)) listener();
      }
    });
  }
}

/// Ownership of one stylesheet registration.
class StyleRegistration {
  final StyleRegistry _registry;

  /// Stable key shared by all owners of this stylesheet.
  final String key;

  int _priority;
  bool _released = false;

  StyleRegistration._(this._registry, this.key, this._priority);

  /// Replaces this registration's rules, optionally changing their priority.
  ///
  /// A shared registration can only be updated to equivalent rules; otherwise
  /// it would silently change the styles of another owner. Returns this handle
  /// on success, or null for invalid updates when assertions are disabled.
  StyleRegistration? update(List<StyleRule> rules, {int? priority}) {
    assert(!_released, 'StyleRegistration has been released.');
    if (_released) return null;

    final nextPriority = priority ?? _priority;
    if (!_registry._update(this, rules, nextPriority)) return null;

    _priority = nextPriority;
    return this;
  }

  /// Releases this owner's reference without affecting remaining owners.
  void release() {
    if (_released) return;
    _released = true;
    _registry._release(key);
  }
}

class _StyleEntry {
  List<String> rules;
  int priority;
  int owners = 1;

  _StyleEntry(this.rules, this.priority);
}
