# Altayo UI Component Consolidation

## Consolidation Scope

The 21 template apps still contain repeated local UI widgets. The global Altayo
library is now the single source of truth for reusable visual primitives,
dashboard structures, media wrappers, feedback states, filters, and layout
helpers.

## Final Altayo Component Architecture

### Foundations

- `AltayoColors`
- `AltayoTypography`
- `AltayoSpacing`
- `AltayoRadius`
- `AltayoElevation`
- `AltayoMotion`
- `AltayoIcons`

### Theme

- `AltayoTheme`
- `AltayoThemeExtension`
- `AltayoContextExtensions`

### Layout

- `AltayoPage`
- `AltayoLayout`
- `AltayoModalSheet`
- `AltayoRefreshList`
- `AltayoTapArea`
- `AltayoSeparatedColumn`
- `AltayoSeparatedRow`
- `AltayoResponsive`

### Navigation

- `AltayoAppBar`
- `AltayoBottomNavigation`
- `AltayoTabs`

### Buttons And Actions

- `AltayoButton`
- `AltayoIconButton`

### Inputs

- `AltayoTextField`
- `AltayoPasswordField`
- `AltayoSearchField`
- `AltayoOtpField`
- `AltayoDropdown`
- `AltayoDatePicker`

### Selection And Filters

- `AltayoCheckbox`
- `AltayoRadio`
- `AltayoSwitch`
- `AltayoChip`
- `AltayoFilterChipGroup`

### Cards And Dashboard

- `AltayoCard`
- `AltayoDashboardSection`
- `AltayoActionGrid`
- `AltayoSummaryBanner`
- `AltayoStatusBanner`

### Lists

- `AltayoListTile`
- `AltayoActivityTile`

### Media And Identity

- `AltayoAvatar`
- `AltayoImage`
- `AltayoIcon`
- `AltayoIconMark`

### Feedback

- `AltayoLoadingIndicator`
- `AltayoSkeleton`
- `AltayoSkeletonList`
- `AltayoEmptyState`
- `AltayoErrorState`
- `AltayoBadge`

### Dialogs And Process

- `AltayoDialog`
- `AltayoStepper`

## Folder Structure

```text
lib/
  altayo_ui/
    components/
      avatars/
      badges/
      buttons/
      cards/
      dashboard/
      date_picker/
      dialogs/
      dropdowns/
      feedback/
      filters/
      icons/
      inputs/
      layout/
      lists/
      media/
      navigation/
      selection/
      stepper/
      tabs/
    extensions/
    foundations/
    theme/
    utils/
```

## Duplicate Patterns Merged

- 21 `custom_icon_widget.dart` implementations -> `AltayoIcon`, `AltayoIconMark`, `AltayoIcons`
- 21 `custom_image_widget.dart` implementations -> `AltayoImage`, `AltayoAvatar`
- 21 `custom_error_widget.dart` implementations -> `AltayoEmptyState`, `AltayoErrorState`
- 5 custom app bars -> `AltayoAppBar`
- 5 custom bottom bars -> `AltayoBottomNavigation`
- 4 custom tab bars -> `AltayoTabs`
- 29 search widgets -> `AltayoSearchField` and app-local search result content
- 28 filter widgets -> `AltayoFilterChipGroup` and `AltayoModalSheet`
- 78 card widgets -> `AltayoCard`, `AltayoDashboardSection`, `AltayoSummaryBanner`, `AltayoStatusBanner`
- 27 bottom sheet widgets -> `AltayoModalSheet`
- 15 empty state widgets -> `AltayoEmptyState`
- repeated list rows -> `AltayoListTile`, `AltayoActivityTile`

## Deprecated App-Local Components

These components should not be used for new migration work and should be
removed as each app is migrated:

- `CustomIconWidget`
- `CustomImageWidget`
- `CustomErrorWidget`
- `CustomAppBar`
- `CustomBottomBar`
- `CustomTabBar`
- local `SearchBarWidget`
- local `FilterChipWidget`
- local `FilterModalWidget`
- local `EmptyStateWidget`
- local loading indicators
- local generic card wrappers
- local generic button wrappers
- local bottom sheet shell widgets

## Component Separation Rules

### Global Components

Use Altayo UI when the component is visual, reusable, and app-agnostic:

- layout shells
- navigation
- buttons and icon actions
- inputs
- cards and dashboard sections
- summary and status visuals
- activity/list rows
- media/avatar/image wrappers
- filters
- empty/error/loading states
- modal and dialog shells

### App-Specific Components

Keep local when the widget contains business semantics or domain data mapping:

- gym class type rules
- pet appointment rules
- travel approval workflow rules
- taxi ride lifecycle
- workout schedule computation
- podcast/music queue behavior
- meal planner calendar semantics
- domain-specific API/state orchestration

## Migration Priority

1. Replace `CustomIconWidget`, `CustomImageWidget`, and `CustomErrorWidget` in all apps.
2. Replace generic app bars, bottom bars, and tabs.
3. Replace bottom sheet shells with `AltayoModalSheet`.
4. Replace search and filter widgets with `AltayoSearchField` and `AltayoFilterChipGroup`.
5. Replace dashboard card shells with `AltayoDashboardSection` and related dashboard components.
6. Replace domain rows with `AltayoActivityTile` or `AltayoListTile`.
7. Delete deprecated local component files after their last references are removed.
