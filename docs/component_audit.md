# Altayo UI Extraction Audit

## Source Inventory

- Found 21 top-level template folders.
- Found 20 Flutter `pubspec.yaml` files in the templates.
- Found 180 obvious reusable UI files by name, including app bars, bottom bars, cards, search fields, text fields, tab bars, and shared image/icon/error widgets.
- Found widespread hardcoded `Color`, `EdgeInsets`, `BorderRadius`, and `Duration` usage, so the rebuilt library centralizes these as tokens.

## Component Groups

- Buttons: repeated `ElevatedButton`, `OutlinedButton`, `TextButton`, icon buttons, CTA buttons, and local loading buttons.
- Inputs: repeated text fields, password fields, search bars, bottom-sheet forms, validation styling, and OTP-style input patterns.
- Cards: repeated stat cards, content cards, selectable cards, profile cards, action cards, alert cards, and dashboard metric cards.
- Navigation: repeated custom app bars, specialized dashboard app bars, bottom bars, floating bars, tab bars, and global navigation wrappers.
- Dialogs and sheets: repeated confirmation modals, detail modals, filters, creation sheets, and action dialogs.
- Feedback: repeated loading indicators, skeleton/shimmer placeholders, error states, and empty-state layouts.
- Lists: repeated settings rows, activity rows, payment rows, task rows, notification rows, and profile rows.

## Duplicates and Inconsistencies

- Multiple templates define near-identical `CustomImageWidget`, `CustomIconWidget`, and `CustomErrorWidget` implementations.
- Several widgets read from a single light theme even when the app supports dark mode.
- Bottom navigation widgets often include hardcoded route names and item labels.
- App bars frequently include screen-specific actions in otherwise reusable wrappers.
- Inputs duplicate border styles, fill colors, icon spacing, password toggles, and validation states.
- Cards frequently mix layout, data, navigation, and visual styling in one screen-local widget.

## Best Patterns Kept

- The later `app_theme.dart` files provided the strongest foundation: Inter-like typography, Material color roles, filled inputs, 12px radius, subtle cards, and light/dark support.
- The custom app bar pattern was kept, but made route-agnostic and parameter-driven.
- The bottom bar variants were kept, but items are now passed in as data instead of embedded in the widget.
- The password/search field behavior was kept, but theme access and hardcoded light colors were removed.
- Card patterns were collapsed into basic, selectable, info, and action variants.

## Normalized Design System

- Colors: primary, secondary, success, warning, error, info, surface, muted surface, borders, skeleton colors.
- Typography: display, headline, title, body, and label scale with a configurable font family.
- Spacing: 8pt scale with semantic padding constants.
- Radius: control, card, sheet, and pill radii.
- Elevation: tokenized shadow levels.
- Motion: fast, normal, slow, and shimmer durations with shared curves.

## Resulting Library

The library intentionally does not merge screens. It extracts reusable UI behavior into app-agnostic widgets:

- `AltayoButton`
- `AltayoTextField`
- `AltayoOtpField`
- `AltayoCard`
- `AltayoAppBar`
- `AltayoBottomNavigation`
- `AltayoDialog`
- `AltayoLoadingIndicator`
- `AltayoSkeleton`
- `AltayoEmptyState`
- `AltayoListTile`

## Enterprise Hardening Pass

The framework was expanded into ALTAYO UI with:

- Token aliases for enterprise naming: `xs`, `sm`, `md`, `lg`, `xl`, `xxl`.
- Elevation `level4`.
- Mobile, tablet, and desktop responsive helpers.
- Theme integration for chips, switches, checkboxes, radios, tabs, dialogs, navigation, cards, and inputs.
- Standalone input wrappers: `AltayoPasswordField`, `AltayoSearchField`.
- Common reusable components: `AltayoChip`, `AltayoBadge`, `AltayoAvatar`, `AltayoSwitch`, `AltayoCheckbox`, `AltayoRadio`, `AltayoDropdown`, `AltayoDatePickerField`, `AltayoStepper`, `AltayoTabs`.
- A Storybook-style component catalog in `example/`.
