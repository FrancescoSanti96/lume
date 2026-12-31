import 'package:material_ui/material_ui.dart';

import 'focus_page.dart';
import 'notes_page.dart';
import 'settings_page.dart';

/// Contenitore principale della navigazione di Lume.
/// Adatta il layout in base alla larghezza disponibile (breakpoint 700 dp):
/// - sotto 700 dp: NavigationBar in basso con 3 destinazioni;
/// - da 700 dp in su: NavigationRail laterale + split-view (Focus e Note affiancate).
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  /// Soglia in pixel logici (dp) per passare dal layout mobile a quello desktop.
  static const double wideBreakpoint = 700;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  // Indici mobile: 0 = Focus, 1 = Note, 2 = Stagioni.
  int _selectedIndex = 0;

  static const _mobilePages = <Widget>[
    FocusPage(),
    NotesPage(),
    SettingsPage(),
  ];

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= HomeShell.wideBreakpoint) {
          return _buildDesktopLayout();
        }
        return _buildMobileLayout();
      },
    );
  }

  Widget _buildMobileLayout() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lume'),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _mobilePages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onDestinationSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.timer_outlined),
            selectedIcon: Icon(Icons.timer),
            label: 'Focus',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'Note',
          ),
          NavigationDestination(
            icon: Icon(Icons.palette_outlined),
            selectedIcon: Icon(Icons.palette),
            label: 'Stagioni',
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    // Su desktop Focus (0) e Note (1) sono affiancate nella prima voce del rail (0);
    // Stagioni (2) corrisponde alla seconda voce del rail (1).
    final railIndex = _selectedIndex == 2 ? 1 : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lume'),
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: railIndex,
            onDestinationSelected: (index) {
              _onDestinationSelected(index == 1 ? 2 : 0);
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.timer_outlined),
                selectedIcon: Icon(Icons.timer),
                label: Text('Studio'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.palette_outlined),
                selectedIcon: Icon(Icons.palette),
                label: Text('Stagioni'),
              ),
            ],
          ),
          const VerticalDivider(width: 1, thickness: 1),
          Expanded(
            child: IndexedStack(
              index: railIndex,
              children: const [
                Row(
                  children: [
                    Expanded(flex: 3, child: FocusPage()),
                    VerticalDivider(width: 1, thickness: 1),
                    Expanded(flex: 2, child: NotesPage()),
                  ],
                ),
                SettingsPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
