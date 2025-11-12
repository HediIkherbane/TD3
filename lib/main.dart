import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'UI/mytheme.dart';
import 'UI/home.dart';
import 'ViewModel/setting_view_model.dart';

void main() {
  runApp(MyTD2App());
}

class MyTD2App extends StatelessWidget {
  const MyTD2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
            SettingViewModel svm = SettingViewModel();
            return svm;
          },
        ),
      ],
      child: Consumer<SettingViewModel>(
        builder: (context, SettingViewModel notifier, child) {
          return MaterialApp(
            title: 'TD3',
            theme: notifier.isDark ? MyTheme.dark() : MyTheme.light(),
            home: const Home(),
          );
        },
      ),
    );
  }
}
