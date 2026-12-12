# ALTAYO UI

ALTAYO UI is an internal Flutter design system and component framework extracted from the mobile template workspace. It provides shared foundations, themes, responsive helpers, and reusable widgets for future Altayo applications.

## Install

```yaml
dependencies:
  altayo_ui_component_library:
    path: ../altayo_ui_component_library
```

## Quick Start

```dart
import 'package:altayo_ui_component_library/altayo_ui_component_library.dart';

MaterialApp(
  theme: AltayoTheme.light(),
  darkTheme: AltayoTheme.dark(),
  home: Scaffold(
    appBar: const AltayoAppBar(title: 'Dashboard'),
    body: AltayoButton(
      title: 'Save',
      type: AltayoButtonType.primary,
      size: AltayoButtonSize.medium,
      onTap: () {},
    ),
  ),
);
```

## Included

- Foundations: color, typography, spacing, radius, elevation, motion
- Themes: light and dark `ThemeData`
- Components: buttons, fields, cards, navigation, dialogs, feedback, selection controls, dropdowns, date picker, stepper, tabs, avatars, badges
- Responsive system: mobile, tablet, desktop breakpoints
- Catalog app: `example/`

## Documentation

- `docs/DesignSystem.md`
- `docs/Components.md`
- `docs/Theming.md`
- `docs/ResponsiveGuide.md`
- `docs/DeveloperGuide.md`
- `docs/component_audit.md`
