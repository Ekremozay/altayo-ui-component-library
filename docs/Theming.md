# Theming ALTAYO UI

## Material App Setup

```dart
MaterialApp(
  theme: AltayoTheme.light(),
  darkTheme: AltayoTheme.dark(),
  themeMode: ThemeMode.system,
);
```

## Custom Font Family

```dart
MaterialApp(
  theme: AltayoTheme.light(fontFamily: 'Roboto'),
  darkTheme: AltayoTheme.dark(fontFamily: 'Roboto'),
);
```

## Reading Theme Values

```dart
final colors = context.colors;
final text = context.textStyles;
final altayo = context.altayo;
```

Use `ColorScheme` for standard Material roles and `AltayoThemeExtension` for success, warning, info, muted surfaces, borders, and skeleton colors.

## Extending Themes

When creating a new component:

- Use `context.colors` for Material roles.
- Use `context.altayo` for extended semantic roles.
- Use token classes for layout and motion.
- Add component-level theme defaults to `AltayoTheme` when the component maps to Material theme APIs.
