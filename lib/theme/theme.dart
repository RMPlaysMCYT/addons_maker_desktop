import 'package:forui/forui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:addons_maker_desktop/theme/color_scheme.dart';

part 'colors.dart';
part 'typography.dart';
part 'style.dart';
part 'icons.dart';

FThemeData get lightTheme {
  // Change this to false to use the desktop variant of this theme.
  const touch = true;

  final colors = lightColors;

  final typography = _typography(colors: colors, touch: touch);

  final icons = _icons();

  final style = _style(colors: colors, typography: typography, touch: touch);

  return FThemeData(
    colors: colors,
    typography: typography,
    icons: icons,
    style: style,
    touch: touch,
  );
}

FThemeData get darkTheme {
  
  const touch = true;
  final colors = darkColors;
  final typography = _typography(colors: colors, touch: touch);
  final icons = _icons();
  final style = _style(colors: colors, typography: typography, touch: touch);

  return FThemeData(
    colors: colors,
    typography: typography,
    icons: icons,
    style: style,
    touch: touch,
  );
}

abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: AppColorScheme.light,
    scaffoldBackgroundColor: AppColorScheme.light.surface,
  );

  static final dark = ThemeData(
    useMaterial3: true,
    colorScheme: AppColorScheme.dark,
    scaffoldBackgroundColor: AppColorScheme.dark.surface,
  );
}
