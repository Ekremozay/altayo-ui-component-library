# ALTAYO UI Design System

## Colors

ALTAYO UI defines semantic color roles through `AltayoColors`, `ColorScheme`, and `AltayoThemeExtension`.

- Primary: main actions and selected navigation
- Secondary: supporting actions and alternate emphasis
- Success: completion, positive status, confirmations
- Warning: attention and recoverable risk
- Error: destructive, failed, and validation states
- Info: neutral guidance and informational callouts
- Surface: cards, dialogs, sheets, controls
- Background: scaffold and page base
- Border: outlines, dividers, subtle separation

Use `context.colors` and `context.altayo` instead of local colors.

## Typography

`AltayoTypography.textTheme()` defines:

- Display
- Headline
- Title
- Body
- Label

The default family is `Inter`, with a configurable `fontFamily` argument on `AltayoTheme.light()` and `AltayoTheme.dark()`.

## Radius

`AltayoRadius` provides:

- `xs`
- `sm`
- `md`
- `lg`
- `xl`
- `pill`

Components use `control`, `card`, `sheet`, and `round` semantic radii.

## Spacing

`AltayoSpacing` provides both 8pt scale tokens and enterprise aliases:

- `xs`
- `sm`
- `md`
- `lg`
- `xl`
- `xxl`

Use semantic padding constants such as `screenPadding`, `cardPadding`, and `compactPadding`.

## Motion

`AltayoMotion` standardizes:

- `fast`
- `normal`
- `slow`

Use shared curves for state changes and shimmer constants for skeletons.

## Elevation

`AltayoElevation` standardizes:

- `level1`
- `level2`
- `level3`
- `level4`

Use `AltayoElevation.shadow()` instead of local shadow definitions.
