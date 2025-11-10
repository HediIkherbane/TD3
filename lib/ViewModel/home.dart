import 'package:flutter/material.dart';
import '../UI/card1.dart';
import '../UI/card2.dart';
import '../UI/card3.dart';
import 'package:settings_ui/settings_ui.dart';



class Home extends StatefulWidget {
  const Home({super.key});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  static List<Widget> pages = <Widget>[Ecran1(), Ecran2(), Ecran3() , EcranSettings()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TD2 App',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Theme.of(context).textSelectionTheme.selectionColor,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Card1'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Card2'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Card3'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),

        ],
      ),
    );
  }
}


class EcranSettings extends StatefulWidget {
  const EcranSettings({super.key});

  @override
  State<EcranSettings> createState() => _EcranSettingsState();
}

class _EcranSettingsState extends State<EcranSettings> {
  bool _dark = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SettingsList(
        darkTheme: SettingsThemeData(
          settingsListBackground: Colors.black,
          settingsSectionBackground: Colors.black,
        ),
        lightTheme: SettingsThemeData(
          settingsListBackground: Colors.white,
          settingsSectionBackground: Colors.white,
        ),
        sections: [
          SettingsSection(
            title: const Text('Theme'),
            tiles: [
              SettingsTile.switchTile(
                initialValue: _dark,
                onToggle: _onToggle,
                title: const Text('Dark mode'),
                leading: const Icon(Icons.invert_colors),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _onToggle(bool value) {
    debugPrint('Dark mode: $value');
    setState(() {
      _dark = value;
    });
  }
}



