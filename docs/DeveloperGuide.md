# ALTAYO UI Developer Guide

## Adding Components

1. Put the widget in the correct `lib/altayo_ui/components/` category.
2. Use enums for variants and states.
3. Use `context.colors`, `context.altayo`, and foundation tokens.
4. Add accessibility semantics for interactive or status UI.
5. Export the component from `lib/altayo_ui_component_library.dart`.
6. Add a preview to `example/lib/main.dart`.
7. Add or update widget tests.
8. Run `flutter analyze` and `flutter test`.

## No Hardcoded Visual Values

Do not add local colors, spacing, radii, animation durations, shadows, or typography sizes in components. Add a token first, then consume that token.

## Preferred Patterns

- Route-free navigation components
- Stateless widgets where possible
- Local state only for intrinsic UI behavior, such as password visibility or OTP focus movement
- Material primitives where reliable, Altayo custom rendering where repeated product behavior needs consistency

## Verification

```bash
dart format lib test example
flutter analyze
flutter test
```

The catalog can be run with:

```bash
cd example
flutter run
```
