import 'package:naki_ui/src/theme/theme_data.dart';
import 'package:naki_ui/src/theme/tokens.dart';

/// Light mode tokens for [theme], resolved as the app resolves them.
Tokens lightTokens([NakiThemeData theme = const NakiThemeData()]) =>
    ThemeConfig(theme: theme).lightTokens;

/// Dark mode tokens for [theme] set as the dark theme.
Tokens darkTokens([NakiThemeData theme = const NakiThemeData()]) =>
    ThemeConfig(darkTheme: theme).darkTokens;
