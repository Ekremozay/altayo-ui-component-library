# ALTAYO UI Responsive Guide

`AltayoResponsive` supports:

- Mobile
- Tablet
- Desktop

## Breakpoints

```dart
AltayoBreakpoints.mobile
AltayoBreakpoints.tablet
AltayoBreakpoints.desktop
```

## Device Class

```dart
final device = AltayoResponsive.deviceOf(context);
```

## Responsive Values

```dart
final padding = AltayoResponsive.value(
  context,
  compact: AltayoSpacing.md,
  tablet: AltayoSpacing.lg,
  desktop: AltayoSpacing.xl,
);
```

## Responsive Columns

```dart
final columns = AltayoResponsive.columns(
  context,
  mobile: 1,
  tablet: 2,
  desktop: 3,
);
```

Use responsive helpers in screens and layout containers. Reusable components should remain intrinsically responsive and avoid fixed app-level assumptions.
