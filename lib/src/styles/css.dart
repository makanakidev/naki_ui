import 'package:jaspr/dom.dart';
import '../models/styling/index.dart';
import '../theme/token_steps.dart';
import '../theme/tokens.dart';
import '../utilities/extensions/index.dart';
import 'text_style.dart';

/// CSS variable holding the selected index of a frosted bottom navigation bar.
const kNavbarIndexVar = '--naki-navbar-index';

/// CSS variable holding the item count of a frosted bottom navigation bar.
const kNavbarCountVar = '--naki-navbar-count';

/// Custom property holding the frosted bottom navbar's refraction filter.
const kNavbarRefractionVar = '--naki-navbar-refraction';

/// Custom property holding the selection droplet's refraction filter.
const kNavbarDropletRefractionVar = '--naki-navbar-droplet-refraction';

/// Custom property holding the frosted bottom navbar's drop shadow, painted
/// on its glass layer so the glass never samples it.
const kNavbarShadowVar = '--naki-navbar-shadow';

/// Custom property holding the color behind a glass card.
const kCardGlassColorVar = '--naki-card-glass-color';

/// Marks a component that handles the Scaffold insets itself.
///
/// A Scaffold body with such a direct child publishes the insets through
/// [kBodyInsetTopVar] and [kBodyInsetBottomVar] instead of padding its content.
const kInsetOwnerClass = 'naki-inset-owner';

/// Marks a scroll view that takes the height of its parent, so a
/// parent Row or Column has to give it one.
const kFillScrollClass = 'naki-fill-scroll';

/// Part of the page Safari keeps above the visible viewport when its toolbar
/// is hidden, measured by the Scaffold because `env()` reports nothing there.
const kViewportInsetTopVar = '--naki-viewport-inset-top';

/// Height of the home indicator while Safari's toolbar is hidden, set by the
/// Scaffold because `env()` reports nothing there either.
const kViewportInsetBottomVar = '--naki-viewport-inset-bottom';

/// How far a repositioned tooltip's arrow moves across it.
const kTooltipArrowXVar = '--naki-tooltip-arrow-x';

/// How far a repositioned tooltip's arrow moves down it.
const kTooltipArrowYVar = '--naki-tooltip-arrow-y';

/// Rotation of a flipped tooltip's arrow.
const kTooltipArrowRotateVar = '--naki-tooltip-arrow-rotate';

/// Height of the Scaffold body covered by a fixed app bar.
const kScaffoldInsetTopVar = '--naki-scaffold-inset-top';

/// Top inset a [kInsetOwnerClass] component has to apply.
const kBodyInsetTopVar = '--naki-body-inset-top';

/// Bottom inset a [kInsetOwnerClass] component has to apply.
const kBodyInsetBottomVar = '--naki-body-inset-bottom';

/// Height of the viewport a Scaffold's bottom bar is expected to cover,
/// worked out in CSS from the bar's type and height. Used until the bar is
/// measured after render, so the page lays out right before hydration.
const kScaffoldBottomOffsetVar = '--naki-scaffold-bottom-offset';

/// Height of the Scaffold body a floating bottom bar is expected to cover
/// with `extendBody`, until the bar is measured after render.
const kScaffoldBottomInsetVar = '--naki-scaffold-bottom-inset';

/// CSS styling utilities and default styles for Naki components.
///
/// Contains default styles for common components
/// (inputs, checkboxes, sliders, etc.) and helper method
/// for color opacity manipulation.
class Css {
  /// Writes a variable token with its fallback value.
  static String _var(Token token, [String? fallback]) =>
      'var($token, ${fallback ?? token.value})';

  /// White at [alpha], scaled by the rim strength in [token].
  static String _glassRim(double alpha, [Token? token]) {
    final strength = _var(token ?? Tokens.current.bottomNavbarGlassRim);
    return 'color-mix(in srgb, white calc($strength * $alpha), transparent)';
  }

  /// Lit edge of a glass surface: a hairline, two highlights and a soft glow.
  static String _glassEdge(Token rim, {String glow = '10px'}) =>
      'inset 0 0 0 1px ${_glassRim(0.45, rim)}, '
      'inset 1.5px 1.5px 1px -0.5px ${_glassRim(0.85, rim)}, '
      'inset -1.5px -1.5px 1px -0.5px ${_glassRim(0.6, rim)}, '
      'inset 0 0 $glow 1px ${_glassRim(0.28, rim)}';

  /// The recipe every glass surface shares: [color] mixed down to [tint] over
  /// a blurred backdrop, finished with an edge lit by [rim].
  ///
  /// [refraction] names a custom property that replaces the blur when set.
  static Map<String, String> _glassSurface({
    required String color,
    required String tint,
    required String blur,
    required Token rim,
    String glow = '10px',
    String? shadow,
    String? refraction,
  }) {
    final frost = 'blur($blur)';
    return {
      'background-color': 'color-mix(in srgb, $color $tint, transparent)',
      '-webkit-backdrop-filter': '$frost saturate(140%)',
      'backdrop-filter': refraction == null
          ? '$frost saturate(140%)'
          : 'var($refraction, $frost) saturate(140%)',
      'box-shadow': [?shadow, _glassEdge(rim, glow: glow)].join(', '),
    };
  }

  /// The frosted bottom navbar's drop shadow, overridable through
  /// [kNavbarShadowVar].
  static String get _navbarGlassShadow =>
      'var($kNavbarShadowVar, ${_var(Tokens.current.glassShadow)})';

  /// Removes the backdrop effect from a glass surface.
  static const _noGlass = {
    '-webkit-backdrop-filter': 'none',
    'backdrop-filter': 'none',
  };

  /// Opaque glass for `prefers-reduced-transparency`.
  static Map<String, String> _glassSolid(String color) => {
    ..._noGlass,
    'background-color': color,
  };

  /// Hitbox for inputs and buttons, which makes the
  /// tap area larger for better UX.
  static const hitbox = {
    'content': '""',
    'position': 'absolute',
    'top': '50%',
    'left': '50%',
    'width': 'max(100%, 48px)',
    'height': 'max(100%, 48px)',
    'transform': 'translate(-50%, -50%)',
  };

  /// Opaque glass with a visible edge for `prefers-contrast`.
  static Map<String, String> _glassHighContrast(String color) => {
    ..._glassSolid(color),
    'box-shadow': 'inset 0 0 0 1.5px currentColor',
  };

  /// Outlined glass for `forced-colors`.
  static const _glassForcedColors = {
    ..._noGlass,
    'outline': '1px solid CanvasText',
  };

  /// Space between a glass spinner's disc and its arc.
  static const _spinnerGlassInset = '8px';

  /// Darkens the content behind the selection droplet.
  static String get _dropletDim {
    final strength = _var(Tokens.current.bottomNavbarGlassDroplet);
    return 'brightness(calc(100% - $strength * 0.25))';
  }

  /// Backdrop of a liquid glass bar where SVG backdrop filters don't work.
  static const _liquidLens = 'blur(8px) saturate(180%)';

  /// Backdrop of a liquid glass droplet where SVG backdrop filters don't work.
  static String get _liquidDroplet => 'blur(2px) saturate(180%) $_dropletDim';

  /// Padding of a scroll view: [padding], plus the Scaffold insets when the
  /// view is [vertical], so its content can scroll clear of the bars.
  static Map<String, String> scrollPadding(
    EdgeInsets? padding, {
    required bool vertical,
  }) => {
    ...?padding?.pProps,
    if (vertical) ...{
      'padding-top': _insetPadding(padding?.top, kBodyInsetTopVar),
      'padding-bottom': _insetPadding(padding?.bottom, kBodyInsetBottomVar),
    },
  };

  /// Adds the inset in [variable] to a padding [value].
  static String _insetPadding(Dim? value, String variable) =>
      'calc(${value?.cssText ?? '0px'} + var($variable, 0px))';

  /// Height at the top of the screen the page can't draw content in.
  static const safeAreaTop =
      'max(env(safe-area-inset-top, 0px), var($kViewportInsetTopVar, 0px))';

  /// Height at the bottom of the screen the page can't draw content in.
  static const safeAreaBottom =
      'max(env(safe-area-inset-bottom, 0px), '
      'var($kViewportInsetBottomVar, 0px))';

  /// Width at the left of the screen the page can't draw content in.
  static const safeAreaLeft = 'env(safe-area-inset-left, 0px)';

  /// Width at the right of the screen the page can't draw content in.
  static const safeAreaRight = 'env(safe-area-inset-right, 0px)';

  /// Bottom inset of the Scaffold body.
  static String get _scaffoldInsetBottom => _var(
    Tokens.current.bottomNavbarInset,
    'var($kScaffoldBottomInsetVar, 0px)',
  );

  /// Top inset of the Scaffold body.
  static const _scaffoldInsetTop = 'var($kScaffoldInsetTopVar, 0px)';

  /// Stops descendants from applying insets that are already handled.
  static const nakiInsetConsumedStyle = {
    kBodyInsetTopVar: '0px',
    kBodyInsetBottomVar: '0px',
  };

  /// Mixes a color with transparent space to apply a custom opacity level.
  ///
  /// [opacity] is a value from 0.0 to 1.0.
  static Color applyOpacity(Token token, double opacity) {
    opacity = opacity > 1 ? opacity / 100 : opacity;
    return Color(_var(token)).withOpacity(opacity);
  }

  // Page layers. Popovers, menus, the calendar and tooltips scroll with their
  // trigger, so they stay below the bars and slide under them with the page.

  /// Behind its parent's content -> `-1`.
  static const _behindZindex = '-1';

  /// Level with its siblings -> `0`.
  static const _baseZindex = '0';

  /// Above the rest of its own component -> `1`.
  static const _raisedZindex = '1';

  /// Popover z-index -> `800`.
  static const _popoverZindex = '800';

  /// Dropdown z-index -> `810`.
  static const _dropdownZindex = '810';

  /// Calendar z-index -> `820`.
  static const _calendarZindex = '820';

  /// Tooltip z-index -> `850`.
  static const _tooltipZindex = '850';

  /// Floating Action Button z-index -> `900`.
  static const _fabZindex = '900';

  /// AppBar z-index -> `950`.
  static const _appBarZindex = '950';

  /// Bottom navigation bar z-index -> `950`.
  static const _bottomNavBarZindex = '950';

  /// Drawer z-index -> `1100`.
  static const _drawerZindex = '1100';

  /// Bottom sheet barrier z-index -> `1199`.
  static const _bottomSheetBarrierZindex = '1199';

  /// Bottom sheet z-index -> `1200`.
  static const _bottomSheetZindex = '1200';

  /// Modal barrier z-index -> `1999`.
  static const _modalBarrierZindex = '1999';

  /// Modal z-index -> `2000`.
  static const _modalZindex = '2000';

  /// Snackbar z-index -> `5000`.
  static const _snackbarZindex = '5000';

  /// Default text truncation CSS styling rule.
  /// Prevents long text from wrapping and clips it with an ellipsis.
  static final nakiTextTruncateStyle = {
    'text-overflow': 'ellipsis',
    'overflow': 'hidden',
    'width': '100%',
    'white-space': 'nowrap',
  };

  /// Background lock CSS styling rule.
  /// Prevents background from scrolling and locks the viewport.
  static final nakiBackgroundLockStyle = {
    'overflow': 'hidden',
    'height': '100dvh',
    'max-height': '100dvh',
    'touch-action': 'none',
  };

  /// Default text max lines CSS styling rule.
  /// Prevents text from wrapping and clips it with an ellipsis
  /// after the defined line count.
  static final nakiTextClampStyle = {
    'display': '-webkit-box',
    '-webkit-box-orient': 'vertical',
    '-webkit-line-clamp': _var(Tokens.current.textMaxLines),
    'line-clamp': _var(Tokens.current.textMaxLines),
    'overflow': 'hidden',
    'height': 'auto',
    'max-height': 'none',
  };

  /// Default text style for form field labels.
  static final nakiLabelStyle = TextStyle(
    fontWeight: .w500,
    fontSize: Dim(null, unit: _var(Tokens.current.fontSizeLabel)),
    color: Color(_var(Tokens.current.labelColor)),
    lineHeight: Dim.normal,
    width: Dim.fitContent,
    margin: const EdgeInsets.only(bottom: Dim.px(12)),
  );

  /// Default text style for helper/hint text.
  static final nakiHelperTextStyle = TextStyle(
    fontSize: Dim(null, unit: _var(Tokens.current.fontSizeHint)),
    color: Color(_var(Tokens.current.subtitleColor)),
    lineHeight: Dim.normal,
    padding: const EdgeInsets.only(bottom: Dim.px(8)),
    margin: EdgeInsets.zero,
    extra: {'white-space': 'pre-wrap', 'word-break': 'break-word'},
  );

  /// Default styles applied to components in their disabled state.
  static final nakiDisabledStyle = {
    'opacity': _var(Tokens.current.disabledOpacity),
    'pointer-events': 'none',
    'color': _var(Tokens.current.disabledColor),
    'border-color': _var(Tokens.current.disabledColor),
  };

  /// Default styles applied to disabled text fields and field-like triggers.
  static final nakiDisabledFieldStyle = {
    'opacity': _var(Tokens.current.disabledOpacity),
    'cursor': 'not-allowed',
    'color': _var(Tokens.current.disabledColor),
    '-webkit-text-fill-color': _var(Tokens.current.disabledColor),
    'border-color': _var(Tokens.current.disabledBgColor),
  };

  /// Default text style for form validation errors.
  static final nakiErrorTextStyle = TextStyle(
    fontSize: Dim(null, unit: _var(Tokens.current.fontSizeError)),
    lineHeight: Dim.normal,
    color: Color(_var(Tokens.current.errorColor)),
    extra: {'white-space': 'pre-wrap', 'word-break': 'break-word'},
  );

  /// Default border styling rule applied to inputs with validation errors.
  static final nakiErrorBorderStyle = {
    'outline': 'none',
    'border': '${_var(Tokens.current.errorBorder)} !important',
  };

  /// Default border styling rule applied to inputs with focus.
  static final nakiFocusBorderStyle = {
    'outline': 'none',
    'border': '${_var(Tokens.current.focusBorder)} !important',
  };

  /// Default styling rule applied to input fields on hover.
  static final nakiFieldHoverStyle = {
    'border': '1px solid var(${Tokens.fieldHoverVariable}) !important',
  };

  /// Default placeholder text styling rule inside inputs.
  static final nakiPlaceholderStyle = {
    'color': _var(Tokens.current.placeholderColor),
    'opacity': _var(Tokens.current.placeholderOpacity),
    'z-index': _baseZindex,
    'position': 'absolute',
  };

  /// Default styling for icons.
  static final nakiIconStyle = {
    'display': 'inline-block',
    'vertical-align': 'middle',
    'box-sizing': 'border-box',
  };

  /// Default styling for single-line text inputs.
  static final nakiInputStyle = {
    'icon-wrapper': {
      'height': _var(Tokens.current.inputHeight),
      'background-color': _var(Tokens.current.fieldBackgroundColor),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'border': _var(Tokens.current.inputBorder),
      'overflow': 'clip',
    },

    'input': {
      'padding': '0 16px',
      'background-color': _var(Tokens.current.fieldBackgroundColor),
      'color': _var(Tokens.current.inputTextColor),
      'font-size': _var(Tokens.current.fontSizeInput),
      'margin': '0',
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'width': 'auto',
      'line-height': 'normal',
      'height': _var(Tokens.current.inputHeight),
      'border': _var(Tokens.current.inputBorder),
      'overflow': 'clip',
    },
  };

  /// Default styling rules for multi-line textareas.
  static final nakiTextareaStyle = {
    'icon-wrapper': {
      'min-height': _var(Tokens.current.inputHeight),
      'background-color': _var(Tokens.current.fieldBackgroundColor),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'border': _var(Tokens.current.inputBorder),
      'overflow': 'clip',
    },

    'input': {
      'min-height': _var(Tokens.current.inputHeight),
      'color': _var(Tokens.current.inputTextColor),
      'font-size': _var(Tokens.current.fontSizeInput),
      'background-color': _var(Tokens.current.fieldBackgroundColor),
      'border': _var(Tokens.current.inputBorder),
      'max-height': '250px',
      'padding': '10px 16px',
      'line-height': _var(Tokens.current.typeProseRoomy.line),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'width': 'auto',
      'margin': '0',
      'overflow': 'clip',
    },
  };

  /// Default styling rules for segmented input fields.
  static final nakiSegmentedInputStyle = {
    'wrapper': {
      'display': 'inline-flex',
      'flex-direction': 'row',
      'align-items': 'center',
      'gap': '10px',
      'width': 'fit-content',
    },

    'segment': {
      'width': '45px',
      'height': '45px',
      'text-align': 'center',
      'font-size': _var(Tokens.current.fontSizeInput),
      'font-weight': _var(Tokens.current.fontWeightSemiBold),
      'color': _var(Tokens.current.inputTextColor),
      'background-color': _var(Tokens.current.fieldBackgroundColor),
      'border': _var(Tokens.current.inputBorder),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'outline': 'none',
      'transition': 'border-color 0.2s, box-shadow 0.2s, background 0.2s',
      'box-sizing': 'border-box',
      'padding': '0',
      'margin': '0',
    },

    'underline': {
      'border-top': 'none',
      'border-left': 'none',
      'border-right': 'none',
      'border-bottom': _var(Tokens.current.inputBorder),
      'border-radius': '0',
      'background-color': 'transparent',
    },
  };

  /// Default CSS styles map for stacked layers.
  static final nakiStackStyle = {
    'position': 'relative',
    'display': 'grid',
    'grid-template-areas': '"stack"',
    'place-items': 'start start',
    'isolation': 'isolate',
    'height': 'fit-content',
    'width': 'fit-content',
  };

  /// Default CSS styles map for safe area.
  static final nakiSafeAreaStyles = {
    'padding-top': safeAreaTop,
    'padding-left': safeAreaLeft,
    'padding-right': safeAreaRight,
    'padding-bottom': safeAreaBottom,
  };

  /// Default CSS styles map for styling check boxes
  /// (wrapper, input tick, disabled states).
  static final nakiCheckboxStyle = {
    'wrapper': {
      'display': 'flex',
      'width': 'fit-content',
      'align-items': 'center',
      'gap': '10px',
    },

    'input': {
      'border': _var(Tokens.current.border),
      'position': 'relative',
      'display': 'inline-block',
      'flex-shrink': '0',
      'cursor': 'pointer',
      '-webkit-appearance': 'none',
      'appearance': 'none',
      'border-radius': _var(Tokens.current.checkboxBorderRadius),
      'padding': '4px',
      'vertical-align': 'middle',
      'width': _var(Tokens.current.checkboxSize),
      'height': _var(Tokens.current.checkboxSize),
      'margin': '0',
      'transition': 'background-color 0.2s, border-color 0.1s',
    },

    'unchecked': {
      'content': '""',
      'display': 'block',
      'width': '100%',
      'height': '100%',
      'rotate': '45deg',
      'background-color': 'white',
      'opacity': '0',
      'transition': 'clip-path 0.3s, opacity 0.1s, rotate 0.3s, translate 0.3s',
      'transition-delay': '0.1s',
      'clip-path':
          'polygon(20% 100%, 20% 80%, 50% 80%, 50% 80%, 70% 80%, 70% 100%)',
      'font-size': _var(Tokens.current.fontSizeMd),
      'line-height': '0.75',
    },

    'checked': {
      'clip-path':
          'polygon(20% 100%, 20% 80%, 50% 80%, 50% 0%, 70% 0%, 70% 100%)',
      'opacity': '1',
    },

    'disabled': nakiDisabledStyle,

    'disabled:before': {
      'background-color': _var(Tokens.current.disabledColor),
    },
  };

  /// [px] of a switch at its default 24px height, scaled to the
  /// `--naki-switch-height` in use.
  static String switchSize(num px) =>
      'calc(${_var(Tokens.current.switchHeight)} * $px / 24)';

  /// The switch track's box and its three-column thumb grid, shared by the
  /// input and the thumb icon layer laid over it.
  static final _switchTrackGeometry = {
    'border': _var(Tokens.current.border),
    'display': 'inline-grid',
    'place-content': 'center',
    'grid-template-columns': '0fr 1fr 1fr',
    'border-radius': _var(Tokens.current.roundPill),
    'padding': switchSize(5),
    'width': switchSize(40),
    'height': switchSize(24),
  };

  /// The thumb's cell in the track grid, shared by the input's `::before`
  /// thumb and the icon slot laid over it.
  static final _switchThumbGeometry = {
    'position': 'relative',
    'grid-column-start': '2',
    'grid-row-start': '1',
    'aspect-ratio': '1 / 1',
    'height': '100%',
    'border-radius': _var(Tokens.current.roundPill),
  };

  /// Default CSS styles map for styling switches
  /// (track, thumb, checked, and disabled states).
  static final nakiSwitchStyle = {
    'wrapper': {
      'display': 'flex',
      'gap': '15px',
      'width': 'fit-content',
      'align-items': 'center',
      'line-height': 'normal',
    },

    'input': {
      ..._switchTrackGeometry,
      'position': 'relative',
      'flex-shrink': '0',
      'cursor': 'pointer',
      '-webkit-appearance': 'none',
      'appearance': 'none',
      'vertical-align': 'middle',
      'transition': 'color 0.3s, grid-template-columns 0.2s',
      'margin': '0',
    },

    'not-checked': {
      'color': _var(Tokens.current.switchInactiveColor),
      'border-color': 'currentcolor',
    },

    'before': {
      ..._switchThumbGeometry,
      'content': '""',
      'background-color': _var(Tokens.current.switchThumbColor),
      'translate': '0',
      'transition':
          'background-color 0.1s, translate 0.2s, inset-inline-start 0.2s',
    },

    'checked': {
      'grid-template-columns': '1fr 1fr 0fr',
      'color': _var(Tokens.current.switchActiveColor),
      'background-color': 'color-mix(in srgb, currentcolor 15%, transparent)',
      'border-color': 'currentcolor',
    },

    'disabled': {
      ...nakiDisabledStyle,
      'background-color': _var(Tokens.current.disabledBgColor),
      'border-color': _var(Tokens.current.disabledBgColor),
    },

    'checked-disabled': {'border-color': 'currentcolor'},

    'disabled:before': {'background-color': 'currentcolor'},

    'checked-disabled:before': {
      'background-color': _var(Tokens.current.backgroundColor),
    },

    'control': {
      'position': 'relative',
      'display': 'inline-grid',
      'flex-shrink': '0',
      'vertical-align': 'middle',
    },

    'icons': {
      ..._switchTrackGeometry,
      'position': 'absolute',
      'top': '0',
      'left': '0',
      'box-sizing': 'border-box',
      'border-color': 'transparent',
      'pointer-events': 'none',
      'transition': 'color 0.3s, grid-template-columns 0.2s',
    },

    'icons-checked': {'grid-template-columns': '1fr 1fr 0fr'},

    'icon-track': {
      'width': switchSize(52),
      'height': switchSize(32),
      'padding': switchSize(2),
      'border-width': '2px',
      'border-radius': _var(Tokens.current.roundPill),
      'grid-template-columns': '0fr ${switchSize(24)} 1fr',
    },

    'icon-track-checked': {
      'grid-template-columns': '1fr ${switchSize(24)} 0fr',
    },

    'icon-slot': {..._switchThumbGeometry, 'display': 'grid'},

    'icon': {
      'grid-area': '1 / 1',
      'display': 'grid',
      'place-items': 'center',
      'color': _var(Tokens.current.backgroundColor),
      'opacity': '0',
      'transition': 'opacity 0.2s',
    },

    'icon-shown': {'opacity': '1'},

    // the glyph sets its 18px size inline, so scaling it needs !important
    'icon-glyph': {
      for (final side in ['width', 'height', 'min-width', 'min-height'])
        side: '${switchSize(18)} !important',
    },

    'icon-disabled': {'color': _var(Tokens.current.disabledColor)},
  };

  /// [factor] times the slider's thumb size, but never less than [floor].
  static String _sliderScaled(double factor, String floor) =>
      'max($floor, calc(${_var(Tokens.current.sliderThumbSize)} * $factor))';

  /// Default CSS styles map for styling range sliders
  /// (track, thumb, progress, tooltips).
  static final nakiSliderStyle = {
    'wrapper': {'display': 'flex', 'position': 'relative'},

    'tooltip': {
      'position': 'absolute',
      'bottom': 'calc(100% + ${_sliderScaled(0.25, '5px')})',
      'opacity': '0',
      'transform': 'translateX(-50%)',
      'background-color': _var(Tokens.current.baseTextColor),
      'color': _var(Tokens.current.backgroundColor),
      'padding': _sliderScaled(0.35, '7px'),
      'pointer-events': 'none',
      'border-radius': _var(Tokens.current.radiusFull),
      'font-size': _sliderScaled(0.6, _var(Tokens.current.fontSizeSm)),
      'min-width': _sliderScaled(1.45, '29px'),
      'min-height': _sliderScaled(1.45, '29px'),
      'text-align': 'center',
      'line-height': 'normal',
    },

    'input': {
      'border': 'none',
      'cursor': 'pointer',
      '-webkit-appearance': 'none',
      'appearance': 'none',
      'border-radius': _var(Tokens.current.radiusMd),
      'background-color': 'transparent',
      'vertical-align': 'middle',
      'margin': '0',
      'width': '100%',
      'height': _var(Tokens.current.sliderThumbSize),
    },

    'active-track': {
      'position': 'absolute',
      'height': 'calc(${_var(Tokens.current.sliderThumbSize)} * 0.5)',
      'border-radius': _var(Tokens.current.radiusMd),
      'top': '50%',
      'pointer-events': 'none',
      'translate': '0 -50%',
      'background': _var(Tokens.current.sliderFill),
    },

    'steps': {
      'position': 'absolute',
      'top': '50%',
      'left': 'calc(${_var(Tokens.current.sliderThumbSize)} * 0.4)',
      'right': 'calc(${_var(Tokens.current.sliderThumbSize)} * 0.4)',
      'translate': '0 -50%',
      'display': 'flex',
      'justify-content': 'space-between',
      'pointer-events': 'none',
    },

    'step': {
      'width': 'calc(${_var(Tokens.current.sliderThumbSize)} * 0.2)',
      'height': 'calc(${_var(Tokens.current.sliderThumbSize)} * 0.2)',
      'border-radius': _var(Tokens.current.radiusFull),
      'background-color': applyOpacity(
        Tokens.current.backgroundColor,
        70,
      ).value,
    },

    'webkit-track': {
      'background-color': applyOpacity(
        Tokens.current.sliderTrackColor,
        38,
      ).value,
      'border-radius': _var(Tokens.current.radiusMd),
      'height': 'calc(${_var(Tokens.current.sliderThumbSize)} * 0.5)',
    },

    'webkit-thumb': {
      'position': 'relative',
      'box-sizing': 'border-box',
      'border-radius': _var(Tokens.current.radiusFull),
      'background-color': _var(Tokens.current.sliderThumbColor),
      'height': _var(Tokens.current.sliderThumbSize),
      'width': _var(Tokens.current.sliderThumbSize),
      '-webkit-appearance': 'none',
      'appearance': 'none',
      'bottom': '50%',
      'box-shadow': '0 0 0 2px ${_var(Tokens.current.sliderThumbColor)}',
      'z-index': '1',
    },

    'moz-track': {
      'width': '100%',
      'background-color': applyOpacity(
        Tokens.current.sliderTrackColor,
        38,
      ).value,
      'border-radius': _var(Tokens.current.radiusMd),
      'height': 'calc(${_var(Tokens.current.sliderThumbSize)} * 0.5)',
    },

    'moz-thumb': {
      'position': 'relative',
      'box-sizing': 'border-box',
      'border-radius': _var(Tokens.current.radiusFull),
      'background-color': _var(Tokens.current.sliderThumbColor),
      'height': _var(Tokens.current.sliderThumbSize),
      'width': _var(Tokens.current.sliderThumbSize),
      'top': '50%',
      'box-shadow': '0 0 0 2px ${_var(Tokens.current.sliderThumbColor)}',
      'z-index': '1',
    },

    'disabled': nakiDisabledStyle.without(['color', 'border-color']),

    'disabled-track': {
      'background-color': _var(Tokens.current.disabledBgColor),
    },

    'disabled-thumb': {
      'background-color': applyOpacity(
        Tokens.current.sliderThumbColor,
        50,
      ).value,
      'box-shadow': 'none',
    },

    'disabled-active-track': {
      'background': applyOpacity(Tokens.current.sliderFill, 20).value,
    },
  };

  /// Default CSS styles map for styling AppBars
  /// (header wrapper, title, actions).
  static final nakiAppBarStyle = {
    'wrapper': {
      'display': 'flex',
      'align-items': 'center',
      'position': 'static',
      'flex-shrink': '0',
      'top': '0',
      'left': '0',
      'width': '100%',
      'gap': '12px',
      'justify-content': 'space-between',
      'padding': '0 ${_var(Tokens.current.paddingMd)}',
      'height': _var(Tokens.current.appbarHeight),
      'background-color': _var(Tokens.current.appbarBgColor),
      'box-shadow': _var(Tokens.current.appbarShadow),
      'line-height': 'normal',
    },

    'title': {
      ...Tokens.current.typeClause.styles,
      'flex-grow': '1',
      ...nakiTextTruncateStyle,
    },

    'actions': {
      'margin-left': 'auto',
      'display': 'flex',
      'align-items': 'center',
    },
  };

  /// Default CSS styles map for styling bottom navigation bar.
  static final nakiBottomNavBarStyle = {
    'wrapper': {
      'display': 'flex',
      'align-items': 'center',
      'flex-shrink': '0',
      'bottom': '0',
      'left': '0',
      'height': _var(Tokens.current.bottomNavbarHeight),
      'background-color': _var(Tokens.current.bottomNavbarBgColor),
      'box-shadow': _var(Tokens.current.bottomNavbarShadow),
      'box-sizing': 'border-box',
      'overflow': 'hidden',
      'z-index': _bottomNavBarZindex,
    },

    // Navbar types
    'fixed': {'width': '100%', 'border-radius': '0', 'padding': '0 3px'},

    // carries the bar's color out through the safe areas, as the app bar does
    'fixed-safe-area': {
      'content': '""',
      'position': 'absolute',
      'top': '0',
      'left': 'calc(-1 * $safeAreaLeft)',
      'right': 'calc(-1 * $safeAreaRight)',
      'bottom': 'calc(-1 * $safeAreaBottom)',
      'z-index': _behindZindex,
      'background-color': _var(Tokens.current.bottomNavbarBgColor),
      'pointer-events': 'none',
    },

    'floating': {
      'width': 'calc(100% - 32px - $safeAreaLeft - $safeAreaRight)',
      'max-width': '600px',
      'border-radius': _var(Tokens.current.radiusLg),
      'box-shadow': _var(Tokens.current.bottomNavbarFloatingShadow),
    },

    'frosted-glass': {
      'width': 'calc(100% - 32px - $safeAreaLeft - $safeAreaRight)',
      'max-width': '600px',
      'border-radius': _var(Tokens.current.radiusFull),
      'background-color': 'transparent',
      'box-shadow': 'none',
      'overflow': 'visible',
    },

    'frosted-glass-rim': {
      'content': '""',
      'position': 'absolute',
      'inset': '0',
      'border-radius': 'inherit',
      'pointer-events': 'none',
      ..._glassSurface(
        color: _var(Tokens.current.bottomNavbarBgColor),
        tint: _var(Tokens.current.bottomNavbarGlassTint),
        blur: _var(Tokens.current.bottomNavbarGlassBlur),
        rim: Tokens.current.bottomNavbarGlassRim,
        shadow: _navbarGlassShadow,
        refraction: kNavbarRefractionVar,
      ),
    },

    'frosted-glass-tile': {
      'position': 'relative',
      'flex': '1 1 0',
      'min-width': '0',
      'padding': '0 5px',
      'border-radius': _var(Tokens.current.radiusFull),
      'line-height': 'normal',
      'transition':
          'scale 0.45s cubic-bezier(0.2, 1.6, 0.35, 1), color 0.15s ease, '
          'background 0.2s ease',
    },

    'frosted-glass-tile-target': {
      'content': '""',
      'position': 'absolute',
      'inset': '0',
    },

    'frosted-glass-indicator': {
      'position': 'absolute',
      'top': '3px',
      'bottom': '3px',
      'inset-inline-start':
          'calc(100% * var($kNavbarIndexVar, 0) / var($kNavbarCountVar, 1) '
          '+ 3px)',
      'width': 'calc(100% / var($kNavbarCountVar, 1) - 6px)',
      'border-radius': _var(Tokens.current.radiusFull),
      'pointer-events': 'none',
      'background-color':
          'color-mix(in srgb, ${_var(Tokens.current.bottomNavbarBgColor)} '
          '${_var(Tokens.current.bottomNavbarGlassDroplet)}, '
          'transparent)',
      '-webkit-backdrop-filter': _dropletDim,
      'backdrop-filter': 'var($kNavbarDropletRefractionVar,) $_dropletDim',
      'box-shadow':
          '0 2px 10px rgba(0, 0, 0, 0.14), '
          'inset 0 0 0 1px ${_glassRim(0.55)}, '
          'inset 1.5px 1.5px 1px -0.5px ${_glassRim(0.9)}, '
          'inset -1.5px -1.5px 1px -0.5px ${_glassRim(0.65)}, '
          'inset 0 0 8px 1px ${_glassRim(0.35)}',
      'clip-path': 'inset(-3px round 999px)',
      'transition': 'inset-inline-start 0.3s cubic-bezier(0.2, 0.9, 0.3, 1)',
    },

    'liquid-glass-lens': {
      '-webkit-backdrop-filter': _liquidLens,
      'backdrop-filter': _liquidLens,
    },

    'liquid-glass-lens-indicator': {
      '-webkit-backdrop-filter': _liquidDroplet,
      'backdrop-filter': _liquidDroplet,
    },

    'frosted-glass-refraction': {
      'position': 'absolute',
      'width': '0',
      'height': '0',
    },

    'frosted-glass-reduced-transparency': {
      'background-color': _var(Tokens.current.bottomNavbarBgColor),
      'box-shadow': _navbarGlassShadow,
      ..._noGlass,
    },

    'frosted-glass-solid-indicator': {
      ..._noGlass,
      'background-color':
          'color-mix(in srgb, '
          '${_var(Tokens.current.primaryColor)} 14%, transparent)',
      'box-shadow': 'none',
    },

    'frosted-glass-high-contrast': {
      'background-color':
          'color-mix(in srgb, '
          '${_var(Tokens.current.bottomNavbarBgColor)} 92%, transparent)',
      'box-shadow': 'inset 0 0 0 1.5px currentColor',
    },

    'frosted-glass-high-contrast-indicator': {
      ..._noGlass,
      'background-color':
          'color-mix(in srgb, '
          '${_var(Tokens.current.primaryColor)} 24%, transparent)',
      'box-shadow': 'inset 0 0 0 2px ${_var(Tokens.current.primaryColor)}',
    },

    'frosted-glass-forced-colors': _glassForcedColors,

    'frosted-glass-forced-colors-indicator': {
      ..._noGlass,
      'outline': '2px solid Highlight',
      'outline-offset': '-2px',
    },

    // Landscape layouts
    'spread-layout': {'justify-content': 'space-around'},

    'centered-layout': {'justify-content': 'space-between'},

    'linear-layout': {'justify-content': 'space-around'},

    // Tile
    'tile': {
      'height': '100%',
      '-webkit-user-select': 'none',
      'user-select': 'none',
      'box-sizing': 'border-box',
      'transition': 'transform 0.15s ease, color 0.15s ease',
      'justify-content': 'center',
      'display': 'flex',
      'align-items': 'center',
      'line-height': 'normal',
      // lets labels and icons size themselves by the tile's width (cqi)
      'container-type': 'inline-size',
    },

    'icon': {
      'width': 'var(${Tokens.navbarIconSizeVariable})',
      'height': 'var(${Tokens.navbarIconSizeVariable})',
    },

    'label': {
      ...Tokens.current.typeControlFine.styles,
      'text-overflow': 'ellipsis',
      'overflow': 'hidden',
      'white-space': 'nowrap',
    },

    'frosted-glass-tile-focus': {
      'border-radius': _var(Tokens.current.radiusFull),
    },

    'tile-focus': {
      'outline': '2px solid ${_var(Tokens.current.primaryColor)}',
      'outline-offset': '-2px',
      'border-radius': _var(Tokens.current.radiusSm),
    },

    'tile-action': {'width': '100%'},

    'pressed-tile': {'scale': '0.96'},

    'hover-tile': {
      'border-radius': 'inherit',
      'background-color':
          'color-mix(in srgb, '
          '${_var(Tokens.current.primaryColor)} 7%, transparent)',
    },

    'fixed-tile': {'flex': '1', 'max-width': '168px'},
  };

  /// Default CSS styles map for styling buttons
  /// (paddings, typography, hover/disabled transitions).
  static final nakiButtonStyle = {
    'height': _var(Tokens.current.buttonHeight),
    'width': _var(Tokens.current.buttonWidth),
    'display': 'flex',
    'box-sizing': 'border-box',
    'padding': _var(Tokens.current.paddingXs),
    'border': _var(Tokens.current.buttonBorder),
    'cursor': 'pointer',
    'border-radius': _var(Tokens.current.buttonBorderRadius),
    'background-color': _var(Tokens.current.buttonBackgroundColor),
    'justify-content': 'center',
    'align-items': 'center',
    'color': _var(Tokens.current.buttonForegroundColor),
    'text-wrap-mode': 'nowrap',
    'text-align': 'center',
    ...Tokens.current.typeControl.styles,
    'transform': 'none',
  };

  /// Default CSS styles map for styling scaffold layout
  /// (wrapper height, main content, floating action button placement).
  static final nakiScaffoldStyle = {
    'wrapper': {
      'display': 'flex',
      'flex-direction': 'column',
      'width': '100%',
      'height': _var(Tokens.current.scaffoldHeight),
      'max-height': _var(Tokens.current.scaffoldHeight),
      'overflow': 'hidden',
      'position': 'relative',
      'padding-top': safeAreaTop,
      'padding-left': safeAreaLeft,
      'padding-right': safeAreaRight,
      'padding-bottom': safeAreaBottom,
      kScaffoldBottomOffsetVar: '0px',
      kScaffoldBottomInsetVar: '0px',
    },

    'appbar': {'z-index': _appBarZindex, 'position': 'absolute'},

    'appbar-inset': {
      'box-sizing': 'border-box',
      'height':
          'calc(${_var(Tokens.current.appbarHeight)} '
          '+ $safeAreaTop)',
      'padding-top': safeAreaTop,
      'padding-left': 'calc(20px + $safeAreaLeft)',
      'padding-right': 'calc(20px + $safeAreaRight)',
    },

    'layout': {
      'display': 'flex',
      'flex': '1',
      'min-height': '0',
      'width': '100%',
      'overflow': 'hidden',
    },

    'sidebar': {
      'flex-shrink': '1',
      'align-self': 'stretch',
      'overflow': 'auto',
      'height': '100%',
      'min-height': '0',
      'box-sizing': 'border-box',
      'padding-top': _scaffoldInsetTop,
    },

    'body': {
      ...nakiInsetConsumedStyle,
      'flex': '1',
      'min-width': '0',
      'min-height': '0',
      'height': '100%',
      'overflow': 'hidden',
      'position': 'relative',
      'box-sizing': 'border-box',
      'padding-top': _scaffoldInsetTop,
      'padding-bottom': _scaffoldInsetBottom,
    },

    // the owner takes over, so its content can pass behind the bars
    'inset-owner-body': {
      kBodyInsetTopVar: _scaffoldInsetTop,
      kBodyInsetBottomVar: _scaffoldInsetBottom,
      'padding-top': '0',
      'padding-bottom': '0',
    },

    'bottom-navbar': {
      'width': '100%',
      'flex-shrink': '0',
      'position': 'sticky',
      'bottom': '0',
      'z-index': _bottomNavBarZindex,
    },

    'fab': {
      'position': 'fixed',
      'bottom':
          'calc(20px + ${_var(Tokens.current.bottomNavbarOffset, 'var($kScaffoldBottomOffsetVar, 0px)')} '
          '+ $safeAreaBottom)',
      'right': 'calc(24px + $safeAreaRight)',
      'transition':
          'bottom ${_var(Tokens.current.tempoBlink)} '
          '${_var(Tokens.current.arrive)}',
      'z-index': _fabZindex,
    },
  };

  /// Default CSS styles map for styling radio buttons
  /// (wrapper, input, checked, disabled states).
  static final nakiRadioBtnStyle = {
    'wrapper': {
      'display': 'flex',
      'gap': '15px',
      'width': 'fit-content',
      'align-items': 'center',
    },

    'input': {
      'position': 'relative',
      'display': 'inline-block',
      'flex-shrink': '0',
      'cursor': 'pointer',
      '-webkit-appearance': 'none',
      'appearance': 'none',
      'border-radius': '999px',
      'padding': '4px',
      'vertical-align': 'middle',
      'border':
          '1px solid ${applyOpacity(Tokens.current.secondaryColor, 80).value}',
      'width': _var(Tokens.current.radioBtnRadius),
      'height': _var(Tokens.current.radioBtnRadius),
      'color': _var(Tokens.current.radioBtnColor),
      'transition': 'border-color 0.2s, background-color 0.2s',
      'margin': '0',
    },

    'before': {
      'content': '""',
      'display': 'block',
      'width': '100%',
      'height': '100%',
      'border-radius': '999px',
      'background-color': 'transparent',
      'transition': 'background-color 0.2s ease-out',
    },

    'checked': {
      'border-color': 'currentcolor',
      'background-color': _var(Tokens.current.backgroundColor),
    },

    'checked:before': {'background-color': 'currentcolor'},

    'disabled': nakiDisabledStyle,
  };

  /// Default CSS style maps for styling dropdown
  /// (wrapper, host, label, options, item, selected item).
  static final nakiDropdownStyle = {
    'wrapper': {
      'position': 'relative',
      'display': 'block',
      'width': _var(Tokens.current.dropdownWidth),
    },

    'trigger': {
      'display': 'inline-flex',
      'justify-content': 'space-between',
      'align-items': 'center',
      'box-sizing': 'border-box',
      'cursor': 'pointer',
      'color': _var(Tokens.current.inputTextColor),
      'font-size': _var(Tokens.current.fontSizeInput),
      'background-color': _var(Tokens.current.fieldBackgroundColor),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'border': _var(Tokens.current.inputBorder),
      'padding': '0 16px',
      'width': '100%',
      'height': _var(Tokens.current.dropdownHeight),
      'text-overflow': 'ellipsis',
      'overflow': 'hidden',
      'white-space': 'nowrap',
    },

    'option': {
      'display': 'block',
      'scroll-snap-align': 'center',
      'scroll-margin-top': '40px',
      'padding': _var(Tokens.current.dropdownOptionPadding),
      'cursor': 'pointer',
      'font-size': _var(Tokens.current.dropdownOptionFontSize),
    },

    'option:selected': {
      'color': _var(Tokens.current.selectedItemColor),
      'background-color': _var(Tokens.current.selectedItemBgColor),
    },

    'placeholder.option': {
      'color': _var(Tokens.current.placeholderColor),
      'pointer-events': 'none',
    },

    'section.option': {
      'font-weight': _var(Tokens.current.fontWeightSectionHeader),
      'font-size': _var(Tokens.current.fontSizeSectionHeader),
      'pointer-events': 'none',
    },

    'inner:after': {
      // arrow down (dropdown closed)
      'content': '""',
      'position': 'relative',
      'width': '8px',
      'height': '8px',
      'border-top': '2px solid currentcolor',
      'border-right': '2px solid currentcolor',
      'rotate': '134deg',
      'margin-bottom': '5px',
      'border-radius': '2px',
    },

    'inner.is-open:after': {
      // arrow up (dropdown open)
      'rotate': '315deg',
      'margin-top': '10px',
    },

    'options-wrapper': {
      'visibility': 'hidden',
      'opacity': '0',
      'overflow': 'hidden',
      'pointer-events': 'none',
      'top': 'calc(100% + 3px)',
      'left': '0',
      'z-index': _dropdownZindex,
      'width': '100%',
      'height': '0',
      'display': 'flex',
      'flex-direction': 'column',
      'position': 'absolute',
      'transform-origin': 'top left',
      'transition':
          'transform 0.2s ease, opacity 0.2s ease, visibility 0.2s ease, height 0.2s ease',
    },

    'open:options-wrapper': {
      'visibility': 'visible',
      'opacity': '1',
      'pointer-events': 'auto',
      'height': 'fit-content',
      'overscroll-behavior': 'none',
      'background-color': _var(Tokens.current.dropdownMenuBgColor),
      'border': _var(Tokens.current.inputBorder),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'box-shadow': _var(Tokens.current.mediumShadow),
      'line-height': 'normal',
      'max-height': _var(Tokens.current.dropdownMenuHeight),
    },

    'upward:options-wrapper': {
      'top': 'auto',
      'bottom': 'calc(100% + 3px)',
      'transform-origin': 'bottom left',
    },

    'search-box': {
      'position': 'sticky',
      'top': '-1px',
      'z-index': _raisedZindex,
      'background-color': _var(Tokens.current.dropdownMenuBgColor),
    },

    'no-search-result': {
      'padding': _var(Tokens.current.paddingMd),
      'font-size': _var(Tokens.current.fontSizeSm),
      'text-align': 'center',
      'color': _var(Tokens.current.placeholderColor),
      '-webkit-user-select': 'none',
      'user-select': 'none',
      'margin': '0 auto',
    },
  };

  /// Default CSS styles map for styling spinner.
  static final nakiSpinnerStyle = {
    'default': {
      'width': _var(Tokens.current.spinnerSize),
      'height': _var(Tokens.current.spinnerSize),
      'border-radius': _var(Tokens.current.radiusFull),
      'border': _var(Tokens.current.spinnerBorder),
      'border-top-color': _var(Tokens.current.spinnerColor),
      'animation': 'nakiSpin 0.8s linear infinite',
      '-webkit-user-select': 'none',
      'user-select': 'none',
      'pointer-events': 'none',
    },

    'glass': {
      'position': 'relative',
      'display': 'inline-block',
      'box-sizing': 'content-box',
      'padding': _spinnerGlassInset,
      'border': 'none',
      'animation': 'none',
      ..._glassSurface(
        color: _var(Tokens.current.spinnerSurfaceColor),
        tint: '20%',
        blur: _var(Tokens.current.spinnerGlassBlur),
        rim: Tokens.current.spinnerGlassRim,
        glow: '8px',
        shadow: _var(Tokens.current.glassShadow),
      ),
    },

    'glass-arc': {
      'content': '""',
      'position': 'absolute',
      'inset': _spinnerGlassInset,
      'box-sizing': 'border-box',
      'border-radius': _var(Tokens.current.radiusFull),
      'border': _var(Tokens.current.spinnerBorder),
      'border-top-color': _var(Tokens.current.spinnerColor),
      'animation': 'nakiSpin 0.8s linear infinite',
    },

    'reduced-motion': {
      'animation-name': 'nakiSpinnerPulse !important',
      'animation-duration': '0.8s !important',
      'animation-timing-function': 'ease-in-out !important',
      'animation-iteration-count': 'infinite !important',
      'animation-direction': 'alternate !important',
    },

    'glass-solid': _glassSolid(_var(Tokens.current.spinnerSurfaceColor)),

    'glass-high-contrast': _glassHighContrast(
      _var(Tokens.current.spinnerSurfaceColor),
    ),

    'glass-forced-colors': _glassForcedColors,

    'ios': {
      'position': 'relative',
      'display': 'inline-block',
      'border': 'none',
      'animation': 'none',
      'border-radius': 'unset',
    },

    'blade': {
      'position': 'absolute',
      'top': '0',
      'height': '25%',
      'background-color': _var(Tokens.current.spinnerBladeColor),
      'border-radius': '2px',
      'left':
          'calc(50% - (min(${_var(Tokens.current.spinnerBorderWidth)}, 4px) / 2))',
      'width': 'min(${_var(Tokens.current.spinnerBorderWidth)}, 4px)',
      'transform-origin': '50% calc(${_var(Tokens.current.spinnerSize)} / 2)',
    },
  };

  /// Default CSS styles map for a form.
  static final nakiFormStyle = {
    'display': 'flex',
    'justify-content': 'flex-start',
    'min-height': '0',
    'min-width': '0',
  };

  /// Default CSS styles map for SingleChildScrollView.
  static final nakiSingleChildScrollViewStyle = {
    'display': 'flex',
    'box-sizing': 'border-box',
    'flex': '1',
    'scrollbar-width': 'none',
  };

  /// Default CSS styles map for ListView.
  static final nakiListViewStyle = {
    'display': 'flex',
    'box-sizing': 'border-box',
    'flex': '1',
    'min-height': '0',
    'min-width': '0',
    'scrollbar-width': 'none',
  };

  /// Default CSS styles map for GridView.
  static final nakiGridViewStyle = {
    'display': 'grid',
    'box-sizing': 'border-box',
    'grid-template-columns': 'repeat(auto-fill, minmax(150px, 1fr))',
    'gap': _var(Tokens.current.gridGap),
    'justify-items': 'start',
    'scrollbar-width': 'none',
  };

  /// Default CSS styles map for PageView.
  static final nakiPageViewStyle = {
    'display': 'flex',
    'box-sizing': 'border-box',
    'overflow-x': 'auto',
    'overflow-y': 'auto',
    'flex': '1',
    'width': '100%',
    'height': '100%',
    'min-height': '0',
    'min-width': '0',
    'scrollbar-width': 'none',
  };

  /// Default CSS styles map for a PageView page that does not scroll, which
  /// has nothing to pass behind the Scaffold's bars.
  static final nakiPageViewStaticPageStyle = {
    'box-sizing': 'border-box',
    'padding-top': _insetPadding(null, kBodyInsetTopVar),
    'padding-bottom': _insetPadding(null, kBodyInsetBottomVar),
  };

  /// Default CSS styles map for CarouselView.
  static final nakiCarouselStyle = {
    'display': 'flex',
    'box-sizing': 'border-box',
    'overflow-x': 'auto',
    'overflow-y': 'hidden',
    'gap': _var(Tokens.current.carouselGap),
    'scrollbar-width': 'none',
  };

  /// Default CSS styles map for TableView / Table.
  static final nakiTableStyle = {
    'wrapper': {
      'border-radius': 'inherit',
      'overflow': 'hidden',
      'display': 'inherit',
    },

    'main': {
      'display': 'flex',
      'overflow-x': 'auto',
      'width': '100%',
      'container-type': 'scroll-state',
      'scrollbar-width': 'none',
    },

    'main-before': {
      'content': '""',
      'display': 'block',
      'position': 'sticky',
      'flex-shrink': '0',
      'min-width': '30px',
      'z-index': '1',
      'pointer-events': 'none',
      'opacity': '0',
      'transition': 'opacity 0.2s',
      'inset-inline-start': '0',
      'margin-inline-end': '-30px',
      'background':
          'radial-gradient(farthest-side at 0 10%, '
          '${_var(Tokens.current.backgroundColor)}, transparent)',
    },

    'main-after': {
      'content': '""',
      'display': 'block',
      'position': 'sticky',
      'flex-shrink': '0',
      'min-width': '30px',
      'z-index': '1',
      'pointer-events': 'none',
      'opacity': '0',
      'transition': 'opacity 0.2s',
      'inset-inline-end': '0',
      'margin-inline-start': '-30px',
      'background':
          'radial-gradient(farthest-side at 100% 10%, '
          '${_var(Tokens.current.backgroundColor)}, transparent)',
    },

    'table': {
      'width': '100%',
      'border-collapse': 'separate',
      'box-sizing': 'border-box',
      'text-align': 'left',
      'flex-shrink': '0',
      'border-spacing': '0',
    },

    'empty': {
      'max-width': '300px',
      'text-align': 'center',
      'margin': '0 auto',
      'padding': '60px 0',
      'text-wrap': 'wrap',
    },
  };

  /// Default CSS styles map for StaggeredView.
  static final nakiStaggeredStyle = {
    'display': 'block',
    'width': '100%',
    'box-sizing': 'border-box',
    'overflow-y': 'auto',
    'scrollbar-width': 'none',
  };

  /// Default CSS styles map for Snackbar.
  static final nakiSnackbarStyle = {
    'position': 'fixed',
    'z-index': _snackbarZindex,
    'display': 'flex',
    'justify-content': 'space-between',
    'max-width':
        'min(600px, calc(100dvw - 16px - $safeAreaLeft - $safeAreaRight))',
    'width': 'max-content',
    'gap': '10px',
    'background-color': _var(Tokens.current.snackbarBgColor),
    'color': _var(Tokens.current.snackbarForegroundColor),
    'border-radius': _var(Tokens.current.snackbarBorderRadius),
    'padding': _var(Tokens.current.snackbarPadding),
    'align-items': 'center',
    'box-shadow': _var(Tokens.current.largeShadow),
    'box-sizing': 'border-box',
    ...Tokens.current.typeProse.styles,
    'animation':
        'nakiSnackbarFadeIn ${_var(Tokens.current.tempoQuick)} '
        '${_var(Tokens.current.arrive)} forwards',
  };

  /// Default CSS styles map for Banner.
  static final nakiBannerStyle = {
    'display': 'flex',
    'gap': '10px',
    'justify-content': 'space-between',
    'background-color': _var(Tokens.current.bannerBgColor),
    'color': _var(Tokens.current.bannerForegroundColor),
    'border-radius': _var(Tokens.current.bannerBorderRadius),
    'padding': _var(Tokens.current.bannerPadding),
    'border': '1px solid ${_var(Tokens.current.bannerBorderColor)}',
    'box-sizing': 'border-box',
    'width': '100%',
    'line-height': 'normal',
    'align-items': 'center',
  };

  /// CSS styles map for a Banner with actions.
  ///
  /// The banner becomes a size container; `layout` is the grid inside it.
  /// Gaps come from margins rather than `column-gap`, so a missing icon or
  /// close button leaves no empty gap behind.
  static final nakiBannerActionsStyle = {
    'root': {
      'display': 'block',
      'container-type': 'inline-size',
      'container-name': 'naki-banner',
    },

    'layout': {
      'display': 'grid',
      'grid-template-columns': 'auto minmax(0, 1fr) auto',
      'row-gap': _var(Tokens.current.pace(12)),
      'align-items': 'start',
    },

    'icon': {
      'grid-column': '1',
      'grid-row': '1',
      'display': 'flex',
      'margin-inline-end': _var(Tokens.current.pace(12)),
    },

    'content': {'grid-column': '2', 'grid-row': '1'},

    'actions': {
      'grid-column': '2 / -1',
      'grid-row': '2',
      'justify-self': 'end',
      'justify-content': 'flex-end',
      'flex-wrap': 'wrap',
      'gap': _var(Tokens.current.pace(8)),
      'margin-top': '0',
    },

    'close': {
      'grid-column': '3',
      'grid-row': '1',
      'display': 'flex',
      'margin-inline-start': _var(Tokens.current.pace(12)),
    },

    // at 560px and wider: actions beside the content, close at the end
    'wide-layout': {
      'grid-template-columns': 'auto minmax(0, 1fr) auto auto',
      'align-items': 'center',
    },

    'wide-actions': {
      'grid-column': '3',
      'grid-row': '1',
      'margin-inline-start': _var(Tokens.current.pace(16)),
    },

    'wide-close': {'grid-column': '4'},
  };

  /// Default CSS styles map for Tooltip.
  static final nakiTooltipStyle = {
    'wrapper': {
      'position': 'relative',
      'display': 'block',
      'width': 'fit-content',
      'max-width': '100%',
    },

    'content': {
      'position': 'absolute',
      'z-index': _tooltipZindex,
      'background-color': _var(Tokens.current.tooltipBgColor),
      'color': _var(Tokens.current.tooltipTextColor),
      'border-radius': _var(Tokens.current.tooltipBorderRadius),
      'padding': _var(Tokens.current.tooltipPadding),
      ...Tokens.current.typeFine.styles,
      'font-size': _var(Tokens.current.tooltipFontSize),
      'pointer-events': 'none',
      'opacity': '0',
      'display': 'none',
      'transition':
          'opacity ${_var(Tokens.current.tempoQuick)} '
          '${_var(Tokens.current.glide)}, '
          'display ${_var(Tokens.current.tempoQuick)} '
          '${_var(Tokens.current.glide)}',
      'transition-behavior': 'allow-discrete',
      'width': 'max-content',
      'max-width':
          'min(380px, calc(100dvw - 16px - $safeAreaLeft - $safeAreaRight))',
      'min-height': '24px',
      'height': 'fit-content',
      'overflow': 'visible',
    },
  };

  /// Default CSS styles map for Popover.
  static final nakiPopoverStyle = {
    'wrapper': {
      'position': 'relative',
      'display': 'block',
      'width': 'fit-content',
      'max-width': '100%',
    },

    'show': {
      'opacity': '1',
      'display': 'block',
      'pointer-events': 'auto',
      'max-height': '100dvh',
      'padding': _var(Tokens.current.popoverPadding),
      'transition': 'opacity 0.15s ease-in-out, display 0.15s ease-in-out',
      'transition-behavior': 'allow-discrete',
    },

    // what closing collapses waits for the fade,
    // so it fades out where it was
    'popup': {
      'position': 'absolute',
      'z-index': _popoverZindex,
      'opacity': '0',
      'display': 'none',
      'pointer-events': 'none',
      'max-height': '0',
      'padding': '0',
      'width': 'max-content',
      'max-width':
          'min(600px, calc(100dvw - 16px - $safeAreaLeft - $safeAreaRight))',
      'box-sizing': 'border-box',
      'background-color': _var(Tokens.current.popoverBgColor),
      'color': _var(Tokens.current.popoverTextColor),
      'border-radius': _var(Tokens.current.popoverBorderRadius),
      'border': '1px solid ${_var(Tokens.current.popoverBorderColor)}',
      'box-shadow': _var(Tokens.current.popoverShadow),
      'transition':
          'opacity 0.15s ease-in-out, display 0.15s ease-in-out, '
          'max-height 0s linear 0.15s, padding 0s linear 0.15s, '
          'transform 0s linear 0.15s',
      'transition-behavior': 'allow-discrete',
    },
  };

  /// Default CSS styles map for Dialog.
  static final nakiDialogStyle = {
    'backdrop': {
      'position': 'fixed',
      'inset': '0',
      'z-index': _modalBarrierZindex,
      'background-color': _var(Tokens.current.dialogBarrierBg),
      'display': 'flex',
      'align-items': 'center',
      'justify-content': 'center',
      'box-sizing': 'border-box',
      'width': '100dvw',
      'height': '100dvh',
      'padding': '$safeAreaTop $safeAreaRight $safeAreaBottom $safeAreaLeft',
      '-webkit-backdrop-filter': 'blur(${_var(Tokens.current.barrierBlur)})',
      'backdrop-filter': 'blur(${_var(Tokens.current.barrierBlur)})',
      'overscroll-behavior': 'none',
      'touch-action': 'none',
      'animation': 'nakiScrimIn 500ms linear both',
    },

    'container': {
      'position': 'relative',
      'z-index': _modalZindex,
      'display': 'flex',
      'flex-direction': 'column',
      'margin': _var(Tokens.current.marginMd),
      'background-color': _var(Tokens.current.dialogBgColor),
      'border-radius': _var(Tokens.current.dialogBorderRadius),
      'padding': _var(Tokens.current.dialogPadding),
      'width': 'auto',
      'height': 'fit-content',
      'max-height': '70dvh',
      'box-shadow': _var(Tokens.current.largeShadow),
      'box-sizing': 'border-box',
      'line-height': 'normal',
      'animation':
          'nakiDialogGrow 500ms cubic-bezier(0.3, 0, 0, 1) backwards, '
          'nakiDialogFadeIn 50ms linear backwards',
    },

    'body': {
      'display': 'flex',
      'flex-direction': 'column',
      'flex': '0 1 auto',
      'min-height': '0',
      'overflow-y': 'auto',
      'overscroll-behavior': 'contain',
      'padding': '4px',
      'margin': '-4px',
    },

    'glass-backdrop': {
      ..._noGlass,
      'animation': 'nakiDialogBarrierIn 500ms linear both',
    },

    'glass-backdrop-exit': {
      'animation': 'nakiDialogBarrierOut 150ms linear both',
    },

    'glass': _glassSurface(
      color: _var(Tokens.current.dialogBgColor),
      tint: _var(Tokens.current.glassTint),
      blur: _var(Tokens.current.dialogGlassBlur),
      rim: Tokens.current.glassRim,
      shadow: _var(Tokens.current.largeShadow),
    ),

    'glass-solid': _glassSolid(_var(Tokens.current.dialogBgColor)),

    'glass-high-contrast': _glassHighContrast(
      _var(Tokens.current.dialogBgColor),
    ),

    'glass-forced-colors': _glassForcedColors,
  };

  /// Default CSS styles map for Sidebar.
  static final nakiSidebarStyle = {
    'height': '100%',
    'width': _var(Tokens.current.drawerWidth),
    'background-color': _var(Tokens.current.drawerBgColor),
    'box-sizing': 'border-box',
    'overflow': 'auto',
    'line-height': 'normal',
  };

  /// Default CSS styles map for Drawer.
  static final nakiDrawerStyle = {
    'wrapper': {
      'overflow': 'hidden',
      'overscroll-behavior': 'none',
      'z-index': _drawerZindex,
      'display': 'inline-flex',
      'position': 'fixed',
      'inset': '0',
      'width': '100dvw',
      'height': '100dvh',
      'background-color': _var(Tokens.current.drawerBarrierBg),
      'box-sizing': 'border-box',
      '-webkit-backdrop-filter': 'blur(${_var(Tokens.current.barrierBlur)})',
      'backdrop-filter': 'blur(${_var(Tokens.current.barrierBlur)})',
      'touch-action': 'none',
      'animation': 'nakiScrimIn 210ms cubic-bezier(0.2, 0.05, 0.25, 1) both',
    },

    'content': {
      'position': 'fixed',
      'top': '0',
      'bottom': '0',
      'overflow': 'auto',
      'z-index': _drawerZindex,
      'padding-top': safeAreaTop,
      'padding-bottom': safeAreaBottom,
      'width': _var(Tokens.current.drawerWidth),
      'background-color': _var(Tokens.current.drawerBgColor),
      'box-shadow': _var(Tokens.current.largeShadow),
      'box-sizing': 'border-box',
      'line-height': 'normal',
    },
  };

  /// Default CSS styles map for BottomSheet.
  static final nakiBottomSheetStyle = {
    'backdrop': {
      'position': 'fixed',
      'inset': '0',
      'z-index': _bottomSheetBarrierZindex,
      'background-color': _var(Tokens.current.bottomSheetBarrierBg),
      'display': 'flex',
      'align-items': 'flex-end',
      'justify-content': 'center',
      'width': '100dvw',
      'height': '100dvh',
      'box-sizing': 'border-box',
      'padding': '$safeAreaTop $safeAreaRight 0 $safeAreaLeft',
      '-webkit-backdrop-filter': 'blur(${_var(Tokens.current.barrierBlur)})',
      'backdrop-filter': 'blur(${_var(Tokens.current.barrierBlur)})',
      'overscroll-behavior': 'none',
      'touch-action': 'none',
      'animation': 'nakiScrimIn 190ms cubic-bezier(0.25, 0.3, 0.15, 1) both',
    },

    'container': {
      'position': 'relative',
      'z-index': _bottomSheetZindex,
      'width': '100%',
      'height': 'fit-content',
      'max-width': '640px',
      'max-height': 'min(50%, ${_var(Tokens.current.bottomSheetMaxHeight)})',
      'padding-bottom': safeAreaBottom,
      'background-color': _var(Tokens.current.bottomSheetBgColor),
      'border-radius': _var(Tokens.current.bottomSheetBorderRadius),
      'box-shadow': _var(Tokens.current.largeShadow),
      'box-sizing': 'border-box',
      'display': 'flex',
      'flex-direction': 'column',
      'overflow': 'auto',
      'overscroll-behavior': 'contain',
      'line-height': 'normal',
      'transition':
          'max-height 250ms cubic-bezier(0.2, 0, 0, 1), '
          'translate 200ms cubic-bezier(0.2, 0, 0, 1)',
      'animation':
          'nakiBottomSheetSlideUp 210ms ${_var(Tokens.current.arrive)} both',
    },

    'expanded': {'max-height': _var(Tokens.current.bottomSheetMaxHeight)},

    'handle-wrapper': {
      'display': 'flex',
      'justify-content': 'center',
      'align-items': 'center',
      'position': 'sticky',
      'top': '-1px',
      'z-index': '1',
      'width': '100%',
      'min-height': '24px',
      'cursor': 'grab',
      'touch-action': 'none',
      'background-color': _var(Tokens.current.bottomSheetBgColor),
      'box-shadow': '0 0 14px 10px ${_var(Tokens.current.bottomSheetBgColor)}',
    },

    'handle-track': {
      'width': '60px',
      'height': '4px',
      'border-radius': _var(Tokens.current.roundPill),
      'background-color': _var(Tokens.current.bottomSheetHandleColor),
    },
  };

  /// Default calendar style
  static final nakiCalendarStyle = {
    'wrapper': {'position': 'relative', 'display': 'block'},

    'default-trigger': {
      'height': _var(Tokens.current.buttonHeight),
      'color': _var(Tokens.current.inputTextColor),
      'font-size': _var(Tokens.current.fontSizeInput),
      'font-weight': _var(Tokens.current.fontWeightNormal),
      'background-color': _var(Tokens.current.fieldBackgroundColor),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'padding': '0 16px',
      'border': _var(Tokens.current.inputBorder),
      '-webkit-user-select': 'none',
      'user-select': 'none',
      'text-align': 'left',
      'justify-content': 'left',
      ...nakiTextTruncateStyle,
    },

    'modal': {
      'top': _var(Tokens.current.calendarTop),
      'bottom': _var(Tokens.current.calendarBottom),
      'left': '50%',
      'transform':
          'translateX(calc(-50% + ${_var(Tokens.current.calendarShiftX)})) '
          'translateY(${_var(Tokens.current.calendarGap)})',
      'z-index': _calendarZindex,
      'overflow': 'auto',
      'box-sizing': 'border-box',
      'max-width': 'min(380px, calc(100dvw - 16px))',
      'max-height': _var(Tokens.current.calendarMaxHeight),
      'overscroll-behavior': 'none',
      'position': 'absolute',
      'background-color': _var(Tokens.current.dropdownMenuBgColor),
      'border': _var(Tokens.current.inputBorder),
      'border-radius': _var(Tokens.current.inputBorderRadius),
      'padding': '8px 5px 0',
      'box-shadow': _var(Tokens.current.popoverShadow),
    },

    'input': {
      'position': 'absolute',
      'top': '0',
      'left': '0',
      'visibility': 'hidden',
      'pointer-events': 'none',
      '-webkit-appearance': 'none',
      'appearance': 'none',
      'margin': '0',
      'height': '0',
      'width': '0',
    },

    'header': {
      'position': 'sticky',
      'top': '-10px',
      'z-index': _raisedZindex,
      'background-color': _var(Tokens.current.dropdownMenuBgColor),
    },

    'years-menu': {'top': 'calc(100% + 3px)', 'bottom': 'auto'},

    'selected': {
      Tokens.current.baseTextColor.name: 'white',
      'border-color': 'transparent',
      'background-color': _var(Tokens.current.primaryColor),
    },
  };

  /// Default CSS styles map for SizedBox.
  static final nakiSizedBoxStyle = {
    'display': 'block',
    'box-sizing': 'border-box',
    'flex-shrink': '0',
  };

  /// Default CSS styles map for Container.
  static final nakiContainerStyle = {
    'display': 'block',
    'height': 'auto',
    'width': 'auto',
    'box-sizing': 'border-box',
  };

  /// Color behind a glass card.
  static String get _cardGlassColor =>
      'var($kCardGlassColorVar, ${_var(Tokens.current.backgroundColor)})';

  /// Default CSS styles map for Card component.
  static final nakiCardStyle = {
    'root': {
      'display': 'block',
      'box-sizing': 'border-box',
      'background-color': _var(Tokens.current.cardBgColor),
      'color': _var(Tokens.current.baseTextColor),
      'border-radius': _var(Tokens.current.cardBorderRadius),
      'transition':
          'box-shadow ${_var(Tokens.current.tempoQuick)} '
          '${_var(Tokens.current.glide)}, '
          'transform ${_var(Tokens.current.tempoQuick)} '
          '${_var(Tokens.current.glide)}, '
          'border-color ${_var(Tokens.current.tempoQuick)} '
          '${_var(Tokens.current.glide)}',
    },

    'elevated': {
      'box-shadow': _var(Tokens.current.cardShadow),

      // forced-colours mode drops shadows; the transparent outline keeps
      // an edge there without changing the card's size
      'outline': '1px solid transparent',
      'outline-offset': '-1px',
    },

    'outlined': {
      'border': '1px solid ${_var(Tokens.current.cardBorderColor)}',
      'box-shadow': 'none',
    },

    'filled': {
      'background-color': _var(Tokens.current.surfaceVariantColor),
      'box-shadow': 'none',
    },

    'glass': _glassSurface(
      color: _cardGlassColor,
      tint: _var(Tokens.current.cardGlassTint),
      blur: _var(Tokens.current.cardGlassBlur),
      rim: Tokens.current.glassRim,
      shadow: _var(Tokens.current.glassShadow),
    ),

    'glass-hover': {
      'box-shadow':
          'var(${Tokens.cardHoverShadowVariable}), '
          '${_glassEdge(Tokens.current.glassRim)}',
    },

    'glass-solid': _glassSolid(_cardGlassColor),

    'glass-high-contrast': _glassHighContrast(_cardGlassColor),

    'glass-forced-colors': _glassForcedColors,
  };

  /// Default CSS styles map for ExpansionPanelList
  /// and ExpansionTile components.
  static final nakiExpansionPanelStyle = {
    'list': {
      'display': 'flex',
      'flex-direction': 'column',
      'width': '100%',
      'background-color': _var(Tokens.current.backgroundColor),
      'overflow': 'hidden',
    },

    'panel': {
      'display': 'block',
      'position': 'relative',
      'transition': 'background-color 200ms ease',
    },

    'header': {
      'display': 'flex',
      'align-items': 'center',
      'justify-content': 'space-between',
      'width': '100%',
      'padding': '8px 12px',
      '-webkit-user-select': 'none',
      'user-select': 'none',
      'background-color': 'transparent',
      'text-align': 'left',
      'text-wrap-mode': 'wrap',
      'color': 'inherit',
    },

    'chevron': {
      'display': 'inline-flex',
      'align-items': 'center',
      'justify-content': 'center',
      'transition': 'transform 250ms cubic-bezier(0.2, 0.8, 0.2, 1)',
      'color': _var(Tokens.current.mutedColor),
    },

    'body-wrapper': {
      'display': 'grid',
      'grid-template-rows': '0fr',
      'transition': 'grid-template-rows 250ms cubic-bezier(0.2, 0.8, 0.2, 1)',
    },

    'body-content': {
      'overflow': 'hidden',
      'box-sizing': 'border-box',
      'text-wrap-mode': 'wrap',
      'line-height': 'normal',
    },

    'body-inner': {'padding': '5px 16px 16px 16px', 'box-sizing': 'border-box'},
  };

  /// Top corners of a CodeBlock tab: the tab group's top radius
  /// less its 6px padding, so the corners stay parallel.
  static final _codeBlockTabRadius = () {
    final corner =
        'max(0px, calc(${_var(Tokens.current.codeBlockTabGroupTopRadius)}'
        ' - 6px))';

    return '$corner $corner 0 0';
  }();

  /// Default CSS styles map for CodeBlock component.
  static final nakiCodeBlockStyle = {
    'wrapper': {
      'background-color': _var(Tokens.current.codeBlockBgColor),
      'color': _var(Tokens.current.baseTextColor),
      'border-radius': _var(Tokens.current.codeBlockBorderRadius),
      'display': 'flex',
      'flex-direction': 'column',
      'min-width': '0',
      'max-width': '100%',
      'box-sizing': 'border-box',
    },

    'tabs': {
      'position': 'relative',
      'display': 'flex',
      'gap': '4px',
      'overflow-x': 'auto',
      'min-width': '0',
      'flex': '1',
    },

    'label': {
      'overflow': 'hidden',
      'text-overflow': 'ellipsis',
      'white-space': 'nowrap',
      'padding': '6px 12px',
    },

    'tab-group': {
      'display': 'flex',
      'flex-shrink': '0',
      'align-items': 'center',
      'justify-content': 'space-between',
      'gap': '8px',
      'background-color': _var(Tokens.current.codeBlockTabGroupBackgroundColor),
      'border-top-left-radius': _var(Tokens.current.codeBlockTabGroupTopRadius),
      'border-top-right-radius': _var(
        Tokens.current.codeBlockTabGroupTopRadius,
      ),
      'padding': '6px',
    },

    'tab': {
      'border': '0',
      ...Tokens.current.typeControl.styles,
      'color': 'inherit',
      'flex-shrink': '0',
      'padding': '6px 12px',
      'border-radius': _codeBlockTabRadius,
      'background-color': 'transparent',
      'cursor': 'pointer',
      '-webkit-user-select': 'none',
      'user-select': 'none',
      'white-space': 'nowrap',
    },

    'selected-tab': {
      'background-color': _var(
        Tokens.current.codeBlockSelectedTabBackgroundColor,
      ),
      'color': _var(Tokens.current.codeBlockSelectedTabForegroundColor),
    },

    'indicator': {
      'position': 'absolute',
      'top': '0',
      'bottom': '0',
      'left': '0',
      'width': '0',
      'border-radius': _codeBlockTabRadius,
      'background-color': _var(
        Tokens.current.codeBlockSelectedTabBackgroundColor,
      ),
      'opacity': '0',
      'pointer-events': 'none',
    },

    'indicator-slide': {
      'transition':
          'transform 250ms cubic-bezier(0.2, 0, 0, 1), '
          'width 250ms cubic-bezier(0.2, 0, 0, 1)',
    },

    'scroll-wrapper': {
      'overflow': 'auto',
      'min-height': '0',
      'scrollbar-width': 'thin',
      'scrollbar-color':
          '${applyOpacity(Tokens.current.glyphQuiet, 0.5).value} transparent',
      ...Tokens.current.typeScript.styles,
      'font-size': _var(Tokens.current.codeBlockFontSize),
      'line-height': '1.5',
      '-webkit-text-size-adjust': '100%',
      'text-size-adjust': '100%',
    },

    'content-wrapper': {
      'position': 'relative',
      'display': 'flex',
      'min-width': '100%',
      'width': 'max-content',
      'padding': '16px 0',
    },

    'highlight-wrapper': {
      'position': 'absolute',
      'top': '16px',
      'left': '0',
      'right': '0',
      'pointer-events': 'none',
    },

    'line': {
      'display': 'block',
      'box-sizing': 'border-box',
      'height': '1.5em',
      'width': '100%',
    },

    'highlighted-line': {
      'background-color': _var(
        Tokens.current.codeBlockHighlightedLineBackgroundColor,
      ),
      'border-left':
          '3px solid ${_var(Tokens.current.codeBlockHighlightedLineBorderColor)}',
    },

    'line-num': {
      'position': 'relative',
      'padding': '0 16px',
      'z-index': '1',
      'display': 'flex',
      'flex-direction': 'column',
      'text-align': 'right',
      'color': _var(Tokens.current.glyphQuiet),
      '-webkit-user-select': 'none',
      'user-select': 'none',
    },

    'pre': {
      'font': 'inherit',
      'position': 'relative',
      'flex-grow': '1',
      'z-index': '1',
      'margin': '0',
      'padding': '0 16px',
    },

    'code': {
      'font': 'inherit',
      'white-space': 'pre',
      'display': 'block',
      'padding': '0',
      'background-color': 'transparent',
    },
  };
}
