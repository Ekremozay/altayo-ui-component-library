import 'package:altayo_ui_component_library/altayo_ui_component_library.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AltayoCatalogApp());
}

class AltayoCatalogApp extends StatelessWidget {
  const AltayoCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ALTAYO UI Catalog',
      debugShowCheckedModeBanner: false,
      theme: AltayoTheme.light(),
      darkTheme: AltayoTheme.dark(),
      home: const CatalogHome(),
    );
  }
}

class CatalogHome extends StatefulWidget {
  const CatalogHome({super.key});

  @override
  State<CatalogHome> createState() => _CatalogHomeState();
}

class _CatalogHomeState extends State<CatalogHome> {
  bool _switchValue = true;
  bool? _checkboxValue = true;
  String _radioValue = 'mobile';
  String? _dropdownValue = 'design';
  DateTime? _dateValue;
  int _bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AltayoAppBar(title: 'ALTAYO UI', showBackButton: false),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AltayoSpacing.catalogMaxWidth,
            ),
            child: GridView.count(
              padding: AltayoSpacing.cardPadding,
              crossAxisCount: AltayoResponsive.columns(
                context,
                mobile: 1,
                tablet: 2,
                desktop: 3,
              ),
              crossAxisSpacing: AltayoSpacing.x2,
              mainAxisSpacing: AltayoSpacing.x2,
              childAspectRatio: AltayoResponsive.value(
                context,
                compact: 1.15,
                tablet: 1.05,
                desktop: 1.1,
              ),
              children: [
                CatalogSection(
                  title: 'Buttons',
                  parameters: 'type, size, loading, enabled, fullWidth, icons',
                  documentation:
                      'Use for primary, secondary, outline, text, and loading actions.',
                  child: Wrap(
                    spacing: AltayoSpacing.x1,
                    runSpacing: AltayoSpacing.x1,
                    children: [
                      AltayoButton(
                        title: 'Primary',
                        onTap: () {},
                        fullWidth: false,
                      ),
                      AltayoButton(
                        title: 'Secondary',
                        type: AltayoButtonType.secondary,
                        onTap: () {},
                        fullWidth: false,
                      ),
                      AltayoButton(
                        title: 'Outline',
                        type: AltayoButtonType.outline,
                        onTap: () {},
                        fullWidth: false,
                      ),
                      AltayoButton.loading(title: 'Loading', fullWidth: false),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Inputs',
                  parameters: 'label, hint, helperText, validator, enabled',
                  documentation:
                      'Text, password, search, OTP, dropdown, and date input patterns.',
                  child: Column(
                    children: [
                      const AltayoTextField(label: 'Text field', hint: 'Name'),
                      const SizedBox(height: AltayoSpacing.x1),
                      const AltayoPasswordField(
                        label: 'Password',
                        hint: 'Enter password',
                      ),
                      const SizedBox(height: AltayoSpacing.x1),
                      const AltayoSearchField(hint: 'Search templates'),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Form Controls',
                  parameters: 'value, groupValue, selected, onChanged',
                  documentation:
                      'Selection primitives for settings, filters, onboarding, and forms.',
                  child: Column(
                    children: [
                      AltayoSwitch(
                        value: _switchValue,
                        label: 'Notifications',
                        description: 'Receive product updates.',
                        onChanged: (value) =>
                            setState(() => _switchValue = value),
                      ),
                      AltayoCheckbox(
                        value: _checkboxValue,
                        label: 'Remember choice',
                        onChanged: (value) =>
                            setState(() => _checkboxValue = value),
                      ),
                      AltayoRadio<String>(
                        value: 'mobile',
                        groupValue: _radioValue,
                        label: 'Mobile layout',
                        onChanged: (value) =>
                            setState(() => _radioValue = value ?? 'mobile'),
                      ),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Chips, Badges, Avatar',
                  parameters: 'tone, selected, label, imageProvider, initials',
                  documentation:
                      'Use chips for filters, badges for compact state, avatars for people/entities.',
                  child: Wrap(
                    spacing: AltayoSpacing.x1,
                    runSpacing: AltayoSpacing.x1,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: const [
                      AltayoChip(label: 'Assist'),
                      AltayoChip(
                        label: 'Selected',
                        type: AltayoChipType.filter,
                        selected: true,
                      ),
                      AltayoBadge(label: 'New'),
                      AltayoBadge(label: 'Warn', tone: AltayoBadgeTone.warning),
                      AltayoAvatar(initials: 'AU'),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Cards and Lists',
                  parameters:
                      'type, title, subtitle, selected, leading, action',
                  documentation:
                      'Reusable surfaces for dashboard metrics, settings rows, and actions.',
                  child: Column(
                    children: const [
                      AltayoCard(
                        title: 'Basic card',
                        subtitle: 'Surface with standardized padding.',
                      ),
                      SizedBox(height: AltayoSpacing.x1),
                      AltayoListTile(
                        title: 'List tile',
                        subtitle: 'Leading, trailing, badge, selected states.',
                        leading: Icon(Icons.layers_outlined),
                        trailing: Icon(Icons.chevron_right_rounded),
                      ),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Dropdown and Date',
                  parameters: 'items, value, firstDate, lastDate, onChanged',
                  documentation:
                      'Form fields for option sets and date selection with theme-aware dialogs.',
                  child: Column(
                    children: [
                      AltayoDropdown<String>(
                        label: 'Team',
                        value: _dropdownValue,
                        items: const [
                          AltayoDropdownItem(value: 'design', label: 'Design'),
                          AltayoDropdownItem(
                            value: 'engineering',
                            label: 'Engineering',
                          ),
                        ],
                        onChanged: (value) =>
                            setState(() => _dropdownValue = value),
                      ),
                      const SizedBox(height: AltayoSpacing.x1),
                      AltayoDatePickerField(
                        label: 'Date',
                        value: _dateValue,
                        onChanged: (value) =>
                            setState(() => _dateValue = value),
                      ),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Navigation',
                  parameters: 'items, currentIndex, variant, showLabels',
                  documentation:
                      'App bar and bottom navigation are app-agnostic and route-free.',
                  child: AltayoBottomNavigation(
                    currentIndex: _bottomIndex,
                    onTap: (index) => setState(() => _bottomIndex = index),
                    items: const [
                      AltayoBottomNavigationItem(
                        icon: Icons.home_outlined,
                        activeIcon: Icons.home_rounded,
                        label: 'Home',
                      ),
                      AltayoBottomNavigationItem(
                        icon: Icons.search_outlined,
                        activeIcon: Icons.search_rounded,
                        label: 'Search',
                      ),
                      AltayoBottomNavigationItem(
                        icon: Icons.person_outline,
                        activeIcon: Icons.person_rounded,
                        label: 'Profile',
                      ),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Dialogs and Feedback',
                  parameters: 'type, actions, label, icon, actionLabel',
                  documentation:
                      'Use for confirmations, async states, empty data, and progressive loading.',
                  child: Column(
                    children: [
                      AltayoButton(
                        title: 'Show dialog',
                        onTap: () => showAltayoDialog<void>(
                          context: context,
                          title: 'Confirm action',
                          message: 'This dialog uses Altayo tokens.',
                          actions: [
                            AltayoDialogAction(
                              label: 'Cancel',
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                            AltayoDialogAction(
                              label: 'Confirm',
                              type: AltayoButtonType.primary,
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AltayoSpacing.x2),
                      const AltayoLoadingIndicator(label: 'Loading data'),
                      const SizedBox(height: AltayoSpacing.x2),
                      const AltayoSkeletonList(itemCount: 2),
                    ],
                  ),
                ),
                CatalogSection(
                  title: 'Empty, Stepper, Tabs',
                  parameters: 'steps, currentIndex, tabs, initialIndex',
                  documentation:
                      'Reusable workflow and zero-state patterns from onboarding and dashboards.',
                  child: Column(
                    children: const [
                      AltayoStepper(
                        currentIndex: 1,
                        steps: [
                          AltayoStepData(title: 'Start'),
                          AltayoStepData(title: 'Review'),
                          AltayoStepData(title: 'Done'),
                        ],
                      ),
                      SizedBox(height: AltayoSpacing.x2),
                      Expanded(
                        child: AltayoTabs(
                          tabs: [
                            AltayoTabItem(
                              label: 'Preview',
                              child: AltayoEmptyState(
                                title: 'No records',
                                message: 'Create one to see content here.',
                              ),
                            ),
                            AltayoTabItem(
                              label: 'Docs',
                              child: Center(child: Text('Tab content')),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CatalogSection extends StatelessWidget {
  const CatalogSection({
    super.key,
    required this.title,
    required this.parameters,
    required this.documentation,
    required this.child,
  });

  final String title;
  final String parameters;
  final String documentation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AltayoCard(
      title: title,
      subtitle: documentation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Parameters: $parameters', style: context.textStyles.bodySmall),
          const SizedBox(height: AltayoSpacing.x2),
          Expanded(child: child),
        ],
      ),
    );
  }
}
