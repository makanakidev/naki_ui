part of 'index.dart';

/// Returns theme switching and caching script.
String themeSwitchingScript(String currentMode, bool cache) {
  const String script = '''
!(function(t){const e=localStorage.getItem("naki-theme-mode"),i="{{MODE}}",s=(t && e) || i,r=document.documentElement;r.classList.add(`naki-\${s}-mode`);t && !e && localStorage.setItem("naki-theme-mode",i);setTimeout(()=>{const b=document.querySelectorAll("base");b.length>1 && b.forEach((i, index)=>index>0 && i.remove());},1000);})({{CACHE}});
''';

  return script
      .replaceAll('{{MODE}}', currentMode)
      .replaceAll('{{CACHE}}', '$cache');
}

/// Updates the root element data attribute with theme mode class.
void updateRootTheme(String mode) {
  if (kIsServer) return;

  void applyTheme() {
    final root = document.documentElement as HTMLElement;

    final modeClass =
        root.className
            .split(' ')
            .where((c) => c.startsWith('naki-') && c.endsWith('-mode'))
            .firstOrNull ??
        '';

    if (modeClass.isNotEmpty) root.classList.remove(modeClass);
    root.classList.add('naki-$mode-mode');
  }

  // WebKit paints the transition from flat snapshots: they drop backdrop
  // blurs, tint Safari's bars, and sit off-screen while its toolbar is hidden.
  final isWebKit = PlatformData.current.isWebKit;

  // Fades the theme's color variables on <html> instead of every element's
  // colors: `color` is inherited, so per-element transitions chain and a deeply
  // nested heading lags ~120ms behind each ancestor that is fading too.
  void fadeTheme() {
    final root = document.documentElement as HTMLElement;
    final isFirstFade = _themeColorVars == null;
    final colorVars = _registerThemeColorVars();

    root.classList.add('switching-theme');
    root.style.setProperty('transition', _colorTransition(colorVars));

    void fade() {
      applyTheme();

      Timer(const Duration(milliseconds: 150), () {
        root.classList.remove('switching-theme');
        if (root.classList.length < 1) root.removeAttribute('class');
        root.style.removeProperty('transition');
        if (root.style.length < 1) root.removeAttribute('style');
      });
    }

    // A variable registered in this task has no registered value to fade
    // from yet, so the first switch waits for a frame to paint one.
    if (!isFirstFade) return fade();

    window.requestAnimationFrame(((num _) => fade()).toJS);
  }

  // A page that turns off the root cross-fade, as a scrolling page may,
  // still fades its colors together rather than element by element.
  final isCrossFadeOff =
      window
          .getComputedStyle(document.documentElement!)
          .getPropertyValue('view-transition-name') ==
      'none';

  if (isWebKit || isCrossFadeOff) return fadeTheme();

  try {
    document.startViewTransition(applyTheme.toJS);
  } catch (_) {
    fadeTheme();
  }
}

/// Theme color variables registered as `<color>`, so they can transition.
List<String>? _themeColorVars;

/// A `transition` that fades [colorVars] together.
String _colorTransition(List<String> colorVars) =>
    [for (final name in colorVars) '$name 120ms ease-out'].join(', ');

/// The `transition` that fades the theme's color variables on an element
/// that sets its own mode, as the page's fade does on `<html>`.
///
/// Registers the variables on first use. One registered in the same task as
/// a switch has no value to fade from yet, so call this ahead of the first.
String themeColorTransition() =>
    kIsServer ? '' : _colorTransition(_registerThemeColorVars());

/// Registers the variables the light and dark themes both set to a color,
/// and returns their names.
///
/// A role usually points at a palette tone, as `var(--naki-mist-100, #FFF)`,
/// and the tones are the same in both modes, so the roles are what change.
/// A registered variable must always hold a color, so a `var()` counts only
/// when its last fallback is one; currentcolor and anything else are
/// skipped, and still follow the registered ones they reference.
List<String> _registerThemeColorVars() {
  if (_themeColorVars case final names?) return names;

  final light = <String, String>{};
  final dark = <String, String>{};

  final sheets = document.styleSheets;

  for (var i = 0; i < sheets.length; i++) {
    final CSSRuleList rules;

    try {
      rules = sheets.item(i)!.cssRules;
    } catch (_) {
      continue; // cross-origin sheet
    }

    for (var j = 0; j < rules.length; j++) {
      final rule = rules.item(j);
      if (rule == null || !rule.isA<CSSStyleRule>()) continue;

      final styleRule = rule as CSSStyleRule;
      final selector = styleRule.selectorText;

      final target =
          selector.contains('.naki-light-mode') || selector.contains(':root')
          ? light
          : selector.contains('.naki-dark-mode')
          ? dark
          : null;

      if (target == null) continue;

      final style = styleRule.style as CSSStyleDeclaration;

      for (var k = 0; k < style.length; k++) {
        final name = style.item(k);
        if (name.startsWith('--')) {
          target[name] = style.getPropertyValue(name).trim();
        }
      }
    }
  }

  bool isColor(String value) =>
      value.toLowerCase() != 'currentcolor' && CSS.supports('color', value);

  // `var(--a, var(--b, #FFF))` holds a color when its last fallback is one
  bool fades(String? value) {
    var rest = value?.trim();

    while (rest != null && rest.startsWith('var(') && rest.endsWith(')')) {
      final inner = rest.substring(4, rest.length - 1);
      var depth = 0;
      String? fallback;

      // the first comma outside brackets starts the fallback
      for (var i = 0; i < inner.length; i++) {
        final char = inner[i];

        if (char == '(') depth++;
        if (char == ')') depth--;

        if (char == ',' && depth == 0) {
          fallback = inner.substring(i + 1).trim();
          break;
        }
      }

      rest = fallback;
    }

    return rest != null && !rest.contains('var(') && isColor(rest);
  }

  final names = <String>[];

  for (final name in light.keys) {
    if (!fades(light[name]) || !fades(dark[name])) continue;

    try {
      CSS.registerProperty(
        PropertyDefinition(
          name: name,
          syntax: '<color>',
          inherits: true,
          initialValue: 'transparent',
        ),
      );
      names.add(name);
    } catch (_) {
      // already registered by the app
    }
  }

  return _themeColorVars = names;
}
