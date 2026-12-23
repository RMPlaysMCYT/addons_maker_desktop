import 'package:material_ui/material_ui.dart';
import 'light_steel.dart';

abstract final class AppColorScheme {
  static const ColorScheme light = ColorScheme.light(
    primary: LightSteel.gunMetal,
    onPrimary: LightSteel.brightSnow,

    secondary: LightSteel.ironGrey,
    onSecondary: LightSteel.brightSnow,

    surface: LightSteel.brightSnow,
    onSurface: LightSteel.shadowGrey,
    onSurfaceVariant: LightSteel.ironGrey,

    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: LightSteel.brightSnow,
    surfaceContainer: LightSteel.platinum,
    surfaceContainerHigh: LightSteel.alabasterGrey,
    surfaceContainerHighest: LightSteel.paleSlate,

    outline: LightSteel.slateGrey,
    outlineVariant: LightSteel.paleSlate,
  );

  static const ColorScheme dark = ColorScheme.dark(
    primary: LightSteel.alabasterGrey,
    onPrimary: LightSteel.shadowGrey,

    secondary: LightSteel.paleSlate2,
    onSecondary: LightSteel.shadowGrey,

    surface: LightSteel.shadowGrey,
    onSurface: LightSteel.brightSnow,
    onSurfaceVariant: LightSteel.paleSlate2,

    surfaceContainerLowest: Color(0xFF191C1F),
    surfaceContainerLow: LightSteel.shadowGrey,
    surfaceContainer: LightSteel.gunMetal,
    surfaceContainerHigh: LightSteel.ironGrey,
    surfaceContainerHighest: LightSteel.ironGrey,

    outline: LightSteel.paleSlate2,
    outlineVariant: LightSteel.ironGrey,
  );
}