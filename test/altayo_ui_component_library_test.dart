import 'package:altayo_ui_component_library/altayo_ui_component_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders core Altayo components in the light theme', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AltayoTheme.light(),
        home: Scaffold(
          appBar: const AltayoAppBar(title: 'Altayo'),
          bottomNavigationBar: AltayoBottomNavigation(
            currentIndex: 0,
            onTap: (_) {},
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
            ],
          ),
          body: ListView(
            children: [
              AltayoButton(title: 'Save', onTap: () {}),
              const AltayoTextField(label: 'Name', hint: 'Enter name'),
              const AltayoPasswordField(label: 'Password'),
              const AltayoSearchField(hint: 'Search'),
              const AltayoCard(title: 'Card', subtitle: 'Reusable content'),
              const AltayoChip(label: 'Filter', selected: true),
              const AltayoBadge(label: 'New'),
              const AltayoAvatar(initials: 'AU'),
              AltayoDropdown<String>(
                label: 'Team',
                items: const [
                  AltayoDropdownItem(value: 'design', label: 'Design'),
                ],
                onChanged: (_) {},
              ),
              const AltayoEmptyState(title: 'No data'),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Altayo'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Search'), findsWidgets);
    expect(find.text('Card'), findsOneWidget);
    expect(find.text('Filter'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Team'), findsOneWidget);
    expect(find.text('No data'), findsOneWidget);
  });

  testWidgets('loading button disables tapping', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AltayoTheme.dark(),
        home: Scaffold(
          body: AltayoButton(
            title: 'Saving',
            loading: true,
            onTap: () => tapped = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Saving'));
    expect(tapped, isFalse);
  });

  testWidgets('renders selection and workflow components', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AltayoTheme.light(),
        home: Scaffold(
          body: Column(
            children: [
              AltayoSwitch(value: true, label: 'Switch', onChanged: (_) {}),
              AltayoCheckbox(value: true, label: 'Checkbox', onChanged: (_) {}),
              AltayoRadio<String>(
                value: 'a',
                groupValue: 'a',
                label: 'Radio',
                onChanged: (_) {},
              ),
              const AltayoStepper(
                steps: [
                  AltayoStepData(title: 'Start'),
                  AltayoStepData(title: 'Finish'),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Switch'), findsOneWidget);
    expect(find.text('Checkbox'), findsOneWidget);
    expect(find.text('Radio'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
  });
}
